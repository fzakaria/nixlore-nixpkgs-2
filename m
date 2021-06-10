From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: etc
Date: Thu, 10 Jun 2021 18:05:49 +0000
Message-ID: <113661.rc649411733@nixpkgs.nixlore.dev>
In-Reply-To: <113661.patch.096640eb24e3@nixpkgs.nixlore.dev>
References: <113661@nixpkgs.nixlore.dev> <113661.patch.096640eb24e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113661#discussion_r649411733
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/versions.nix b/lib/versions.nix
> @@ -1,13 +1,29 @@
> [...]
>  
>    /* Break a version string into its component parts.
>  
>       Example:
>         splitVersion "1.2.3"
>         => ["1" "2" "3"]
> +
> +     Remark: the builtins version of `splitVersion` -- which is

I'm wondering if this isn't a Frenchism. I would use `Note:` instead.
