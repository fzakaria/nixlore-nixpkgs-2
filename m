From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mox: init at 0.0.5
Date: Mon, 10 Jul 2023 19:06:46 +0000
Message-ID: <230406.rc1258721032@nixpkgs.nixlore.dev>
In-Reply-To: <230406.patch.9986d2cc9039@nixpkgs.nixlore.dev>
References: <230406@nixpkgs.nixlore.dev> <230406.patch.9986d2cc9039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230406#discussion_r1258721032
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5875,6 +5875,8 @@ with pkgs;
>  
>    moosefs = callPackage ../tools/filesystems/moosefs { };
>  
> +  mox = callPackage ../servers/mox { };

```suggestion
  mox = callPackage ../servers/mail/mox { };
```
