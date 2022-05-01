From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantheon.granite7: init at 7.0.0
Date: Sun, 01 May 2022 09:21:08 +0000
Message-ID: <171082.rc862447239@nixpkgs.nixlore.dev>
In-Reply-To: <171082.rc862427716@nixpkgs.nixlore.dev>
References: <171082@nixpkgs.nixlore.dev> <171082.rc862427716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171082#discussion_r862447239
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/pantheon/default.nix b/pkgs/desktops/pantheon/default.nix
> @@ -121,6 +121,8 @@ lib.makeScope pkgs.newScope (self: with self; {
>  
>    granite = callPackage ./granite { };

Not sure - I don't plan to point `pantheon.granite` to newer versions... The number "7" is hardcoded [everywhere](https://github.com/elementary/granite/search?q=granite-7) on upstream so I will probably just remove `pantheon.granite` when `granite` is removed from [PPA](https://launchpad.net/~elementary-os/+archive/ubuntu/stable?field.series_filter=jammy) and just keep `pantheon.granite7` :thinking:
