From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prismlauncher: bubblewrap and disable gamemodeSupport by default
Date: Mon, 27 May 2024 16:57:40 +0000
Message-ID: <236655.c2133833241@nixpkgs.nixlore.dev>
In-Reply-To: <236655@nixpkgs.nixlore.dev>
References: <236655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236655#issuecomment-2133833241
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the status on this?

I think the big unresolved issue here is about how to deal with DBus (https://github.com/NixOS/nixpkgs/pull/236655#issuecomment-1586929021). I don't see any existing usage of dbus-proxy wrappers in nixpkgs. DBus itself is a big security concern and filtering it without impact "user expectation" seems to be hard. Personally I do not rely on "open directory" shortcut from the launcher but open it manually in `dolphin`, so the DBus blockage does not bother me.

Also the upstream bwrap solution is stuck as well. https://github.com/PrismLauncher/PrismLauncher/pull/1160
