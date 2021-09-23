From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.spacy: 3.0.6 -> 3.1.3, python3Packages.thinc: 8.0.3 -> 8.0.10
Date: Thu, 23 Sep 2021 21:05:09 +0000
Message-ID: <139142.rc715154170@nixpkgs.nixlore.dev>
In-Reply-To: <139142.patch.d75d8ab0b95b@nixpkgs.nixlore.dev>
References: <139142@nixpkgs.nixlore.dev> <139142.patch.d75d8ab0b95b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139142#discussion_r715154170
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spacy/default.nix b/pkgs/development/python-modules/spacy/default.nix
> @@ -1,37 +1,40 @@
> [...]
> +  version = "3.1.3";
> +
> +  disabled = pythonOlder "3.6";
>  
>    src = fetchPypi {
>      inherit pname version;
> -    hash = "sha256-ViirifH1aAmciAsSqcN/Ts4pq4kmBmDP33KMAnEYecU=";
> +    sha256 = "18n200hjdz6jlixx214xwyxwaj611srsn64glhp1k5vrl9j4w22q";

Same note there.
