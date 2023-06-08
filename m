From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prismlauncher: bubblewrap and disable gamemodeSupport by default
Date: Thu, 08 Jun 2023 18:53:20 +0000
Message-ID: <236655.c1583166301@nixpkgs.nixlore.dev>
In-Reply-To: <236655@nixpkgs.nixlore.dev>
References: <236655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236655#issuecomment-1583166301
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I assume this breaks on Darwin, as there is no bwrap?

`prismlauncher-unwrapped` only supports linux currently so it should not matter. But I guarded the default setting by `availableOn` now, anyway.

Also the desktop item in `share` was lost and it's fixed now.
