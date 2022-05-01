From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantheon.granite7: init at 7.0.0
Date: Sun, 01 May 2022 06:06:33 +0000
Message-ID: <171082.rc862427716@nixpkgs.nixlore.dev>
In-Reply-To: <171082.patch.b8ef8ac17610@nixpkgs.nixlore.dev>
References: <171082@nixpkgs.nixlore.dev> <171082.patch.b8ef8ac17610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171082#discussion_r862427716
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/pantheon/default.nix b/pkgs/desktops/pantheon/default.nix
> @@ -121,6 +121,8 @@ lib.makeScope pkgs.newScope (self: with self; {
>  
>    granite = callPackage ./granite { };

can we add `granite6` as package, so it can be used specifically?
```suggestion
  granite6 = callPackage ./granite { };
  granite = granite6;
```
