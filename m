From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] undocker: init at 1.0.3
Date: Sun, 27 Nov 2022 10:01:24 +0000
Message-ID: <202205.rc1032901344@nixpkgs.nixlore.dev>
In-Reply-To: <202205.patch.98156284c2f5@nixpkgs.nixlore.dev>
References: <202205@nixpkgs.nixlore.dev> <202205.patch.98156284c2f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202205#discussion_r1032901344
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/undocker/default.nix b/pkgs/tools/misc/undocker/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchFromSourcehut {
> +    owner = "~motiejus";
> +    repo = "undocker";
> +    rev = "v${version}";
> +    sha256 = "sha256-SmtM25sijcm5NF0ZrSqrRQDXiLMNp8WGAZX9yKvj1rQ=";
> +  };
> +
> +  vendorSha256 = "pQpattmS9VmO3ZIQUFn66az8GSmB4IvYhTTCFn6SUmo=";

consider
```suggestion
  vendorHash = "sha256-pQpattmS9VmO3ZIQUFn66az8GSmB4IvYhTTCFn6SUmo=";
```
