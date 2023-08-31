From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] megasync: enable nautilus extension support
Date: Thu, 31 Aug 2023 13:29:22 +0000
Message-ID: <252571.rc1311631444@nixpkgs.nixlore.dev>
In-Reply-To: <252571.patch.a4a537a490b3@nixpkgs.nixlore.dev>
References: <252571@nixpkgs.nixlore.dev> <252571.patch.a4a537a490b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252571#discussion_r1311631444
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/megasync/default.nix b/pkgs/applications/misc/megasync/default.nix
> @@ -25,6 +25,7 @@
>  , swig
>  , unzip
>  , wget
> +, enableExtNautilus ? true, gnome

```suggestion
, enableExtNautilus ? true
, gnome
```
