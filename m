From: "wkral" <wkral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regreet: run through dbus
Date: Wed, 05 Apr 2023 00:26:32 +0000
Message-ID: <222826.c1496764811@nixpkgs.nixlore.dev>
In-Reply-To: <222826@nixpkgs.nixlore.dev>
References: <222826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222826#issuecomment-1496764811
X-GitHub-Login: wkral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't realize this PR existed, happy to defer. I think the change @RaitoBezarius is asking for is to make the path to `dbus-run-session` explicit which can be done with `${pkgs.dbus}/bin/dbus-run-session`. That way this module doesn't have to rely on the PATH being set somewhere else as it's unclear where exactly that is.
