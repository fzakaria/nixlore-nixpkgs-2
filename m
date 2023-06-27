From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sexp: init at 0.8.6
Date: Tue, 27 Jun 2023 16:22:54 +0000
Message-ID: <239889.rc1244023825@nixpkgs.nixlore.dev>
In-Reply-To: <239889.patch.d8c6a48180ef@nixpkgs.nixlore.dev>
References: <239889@nixpkgs.nixlore.dev> <239889.patch.d8c6a48180ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239889#discussion_r1244023825
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sexp/default.nix b/pkgs/development/libraries/sexp/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  pname = "sexp";
> +  version = "0.8.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "rnpgp";
> +    repo = "sexp";
> +    rev = "v${version}";
> +    sha256 = "sha256-NpDSoBxEM8g/SugLmT8E5+YZPDFIGHa4eXLjdzQxaiw=";

```suggestion
    hash = "sha256-NpDSoBxEM8g/SugLmT8E5+YZPDFIGHa4eXLjdzQxaiw=";
```
