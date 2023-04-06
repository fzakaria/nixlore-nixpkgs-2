From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amdctl: init at 0.11
Date: Thu, 06 Apr 2023 20:15:58 +0000
Message-ID: <225037.rc1160214930@nixpkgs.nixlore.dev>
In-Reply-To: <225037.patch.badd68a4df27@nixpkgs.nixlore.dev>
References: <225037@nixpkgs.nixlore.dev> <225037.patch.badd68a4df27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225037#discussion_r1160214930
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/amdctl/default.nix b/pkgs/os-specific/linux/amdctl/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  pname = "amdctl";
> +  version = "0.11";
> +
> +  src = fetchFromGitHub {
> +    owner = "kevinlekiller";
> +    repo = "amdctl";
> +    rev = "v${version}";
> +    sha256 = "sha256-2wBk/9aAD7ARMGbcVxk+CzEvUf8U4RS4ZwTCj8cHNNo=";

```suggestion
    hash = "sha256-2wBk/9aAD7ARMGbcVxk+CzEvUf8U4RS4ZwTCj8cHNNo=";
```
