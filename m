From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Dlang update
Date: Sat, 06 Mar 2021 17:50:29 +0000
Message-ID: <115265.rc588910202@nixpkgs.nixlore.dev>
In-Reply-To: <115265.patch.2810e2630ce6@nixpkgs.nixlore.dev>
References: <115265@nixpkgs.nixlore.dev> <115265.patch.2810e2630ce6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115265#discussion_r588910202
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/tilix/default.nix b/pkgs/applications/terminal-emulators/tilix/default.nix
> @@ -16,17 +16,18 @@
> [...]
> +  version = "1.9.4";
>  
>    src = fetchFromGitHub {
>      owner = "gnunn1";
>      repo = "tilix";
> -    rev = "ffcd31e3c0e1a560ce89468152d8726065e8fb1f";
> -    sha256 = "1bzv7xiqhyblz1rw8ln4zpspmml49vnshn1zsv9di5q7kfgpqrgq";
> +    rev = "${version}";

```suggestion
    rev = version;
```
