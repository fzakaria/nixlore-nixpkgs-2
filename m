From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beancount-language-server: refactor -> 1.1.1
Date: Sun, 15 May 2022 11:20:57 +0000
Message-ID: <171766.rc873152996@nixpkgs.nixlore.dev>
In-Reply-To: <171766.patch.79772f20c52d@nixpkgs.nixlore.dev>
References: <171766@nixpkgs.nixlore.dev> <171766.patch.79772f20c52d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171766#discussion_r873152996
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/beancount-language-server/default.nix b/pkgs/development/tools/beancount-language-server/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  cargoSha256 = "sha256-NTUs9ADTn+KoE08FikRHrdptZkrUqnjVIlcr8RtDvic=";
> +
> +  src = fetchFromGitHub {
> +    owner = "polarmutex";
> +    repo = "beancount-language-server";
> +    rev = "v${version}";
> +    sha256 = "sha256-CkwNxamkErRo3svJNth2F8NSqlJNX+1S/srKu6Z+mX4=";
> +  };

```suggestion
  version = "1.1.1";

  src = fetchFromGitHub {
    owner = "polarmutex";
    repo = "beancount-language-server";
    rev = "v${version}";
    sha256 = "sha256-CkwNxamkErRo3svJNth2F8NSqlJNX+1S/srKu6Z+mX4=";
  };

  cargoSha256 = "sha256-NTUs9ADTn+KoE08FikRHrdptZkrUqnjVIlcr8RtDvic=";
```
