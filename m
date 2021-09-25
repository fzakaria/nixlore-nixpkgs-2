From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.spacy: 3.0.6 -> 3.1.3, python3Packages.thinc: 8.0.3 -> 8.0.10
Date: Sat, 25 Sep 2021 18:08:28 +0000
Message-ID: <139142.rc716078682@nixpkgs.nixlore.dev>
In-Reply-To: <139142.rc715154011@nixpkgs.nixlore.dev>
References: <139142@nixpkgs.nixlore.dev> <139142.rc715154011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139142#discussion_r716078682
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spacy-transformers/default.nix b/pkgs/development/python-modules/spacy-transformers/default.nix
> @@ -11,11 +12,13 @@
> [...]
> +  version = "1.0.6";
> +
> +  disabled = pythonOlder "3.6";
>  
>    src = fetchPypi {
>      inherit pname version;
> -    hash = "sha256-AYshH2trMTgeSkAPRb6wRWpm4gA5FaKV2NJd+PhzAy4=";
> +    sha256 = "sha256-zkpSaiqb0wUTugmbeREVJyZzv5qxXXw4YFBpXzdSUXE=";

> I think `hash =` is slightly preferred to `sha256 =` since `hash =` is more future-proof.

it does not matter
