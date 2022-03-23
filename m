From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cryptography-vectors: normalise attr name
Date: Wed, 23 Mar 2022 05:55:18 +0000
Message-ID: <165380.rc832874273@nixpkgs.nixlore.dev>
In-Reply-To: <165380.patch.8df794979125@nixpkgs.nixlore.dev>
References: <165380@nixpkgs.nixlore.dev> <165380.patch.8df794979125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165380#discussion_r832874273
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -42,6 +42,7 @@ mapAliases ({
>    class-registry = phx-class-registry; # added 2021-10-05
>    ConfigArgParse = configargparse; # added 2021-03-18
>    cozy = throw "cozy was removed because it was not actually https://pypi.org/project/Cozy/."; # added 2022-01-14
> +  cryptography_vectors = cryptography-vectors;

```suggestion
  cryptography_vectors = cryptography-vectors; # Added 2022-03-23
```

So this can be automatically cleaned up using #161146
