From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mechanicalsoup: 1.0.0 -> 1.1.0
Date: Wed, 02 Jun 2021 21:47:08 +0000
Message-ID: <124978.rc644342226@nixpkgs.nixlore.dev>
In-Reply-To: <124978.patch.794d93115634@nixpkgs.nixlore.dev>
References: <124978@nixpkgs.nixlore.dev> <124978.patch.794d93115634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124978#discussion_r644342226
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -36,4 +36,5 @@ mapAliases ({
>    smart_open = smart-open; # added 2021-03-14
>    google_api_python_client = google-api-python-client; # added 2021-03-19
>    googleapis_common_protos = googleapis-common-protos; # added 2021-03-19
> +  mechanicalsoup = MechanicalSoup;  # added 2021-06-01

Isn't this backwards, how did this ever build? It shadows the actual `pythonPackages.mechanicalsoup` attr afaict
