From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wordlists: init at unstable-2020-11-23
Date: Wed, 05 May 2021 15:28:14 +0000
Message-ID: <104712.rc626671313@nixpkgs.nixlore.dev>
In-Reply-To: <104712.rc626617940@nixpkgs.nixlore.dev>
References: <104712@nixpkgs.nixlore.dev> <104712.rc626617940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104712#discussion_r626671313
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/wordlists/rockyou.nix b/pkgs/tools/security/wordlists/rockyou.nix
> @@ -0,0 +1,31 @@
> [...]
> +    repo = "wordlists";
> +    rev = "debian/${version}";
> +    sha256 = "sha256-viOd8iKLTiHrPF0azICp/F16JrPUfo4kbcGUPD2/cRs=";
> +  } + "/rockyou.txt.gz";
> +
> +  unpackCmd = ''
> +    mkdir src
> +    gzip -dc ${src} > src/rockyou.txt

I prefer the original one: it makes it explicit that the source is only the `.txt.gz` file.
