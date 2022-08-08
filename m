From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperless-ngx: update to 1.8.0, python3Packages.django-q: add gador as maintainer, switch to GitHub
Date: Mon, 08 Aug 2022 22:01:15 +0000
Message-ID: <185669.c1208657769@nixpkgs.nixlore.dev>
In-Reply-To: <185669@nixpkgs.nixlore.dev>
References: <185669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185669#issuecomment-1208657769
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On nixos x86_64:
> 
> ```
> builder for '/nix/store/08vaqjyaqwdrhb1xc8vjngxzkdd5di4y-python3.10-HyperKitty-1.3.5.drv' failed with exit code 1; last 10 log lines:
>   Requirement already satisfied: robot-detection>=0.3 in /nix/store/1zz2jpn01s2prbqnh3dxqakimradw54z-python3.10-robot-detection-0.4/lib/python3.10/site-packages (from HyperKitty==1.3.5) (0.4)
>   Requirement already satisfied: django-compressor>=1.3 in /nix/store/nk954l1mqlqrsvshnj4rxbjc6hrqk85z-python3.10-django-compressor-4.1/lib/python3.10/site-packages (from HyperKitty==1.3.5) (4.1)
>   Requirement already satisfied: networkx>=2.0 in /nix/store/m15pg6i8611sp68m4blsgr2bhf8yrb9s-python3.10-networkx-2.8.4/lib/python3.10/site-packages (from HyperKitty==1.3.5) (2.8.4)
>   Requirement already satisfied: django-extensions>=1.3.7 in /nix/store/gck2sw46nx5ym1vy57ryi09qfcsa21fm-python3.10-django-extensions-3.2.0/lib/python3.10/site-packages (from HyperKitty==1.3.5) (3.2.0)
>   Requirement already satisfied: pytz>=2012 in /nix/store/vzq0cn3r7zfcgcb8lc6gsg3sblrlnphz-python3.10-pytz-2022.1/lib/python3.10/site-packages (from HyperKitty==1.3.5) (2022.1)
>   Requirement already satisfied: django-gravatar2>=1.0.6 in /nix/store/y9xg8408j2sq11a3w8mmqw5awrq655qa-python3.10-django-gravatar2-1.4.4/lib/python3.10/site-packages (from HyperKitty==1.3.5) (1.4.4)
>   Requirement already satisfied: mistune>=2.0.0rc1 in /nix/store/7980wp7s2mdpddk3ns15iwsfp3c097l5-python3.10-mistune-2.0.4/lib/python3.10/site-packages (from HyperKitty==1.3.5) (2.0.4)
>   ERROR: Could not find a version that satisfies the requirement django-q>=1.0.0 (from hyperkitty) (from versions: none)
>   ERROR: No matching distribution found for django-q>=1.0.0
>   
> ```
> 
> This causes `mailman-web` to fail to build.

Fixed. The error came from a wrongful interpretation of the `pyproject.toml` file.
