From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dokuwiki: add test for login
Date: Mon, 03 Aug 2020 19:46:10 +0000
Message-ID: <94617.rc464625435@nixpkgs.nixlore.dev>
In-Reply-To: <94617.patch.20f052b6f698@nixpkgs.nixlore.dev>
References: <94617@nixpkgs.nixlore.dev> <94617.patch.20f052b6f698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94617#discussion_r464625435
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/dokuwiki.nix b/nixos/tests/dokuwiki.nix
> @@ -46,6 +46,7 @@ in {
>      };
>      services.dokuwiki."site2.local" = {
>        aclUse = true;

```suggestion
```
This is true by default.
