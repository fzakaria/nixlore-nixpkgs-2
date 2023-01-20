From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] paperwork: use Levenshtein
Date: Fri, 20 Jan 2023 19:41:30 +0000
Message-ID: <211641.c1398849436@nixpkgs.nixlore.dev>
In-Reply-To: <211641@nixpkgs.nixlore.dev>
References: <211641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211641#issuecomment-1398849436
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently the same is required for paperwork proper.
```error: builder for '/nix/store/g6c7zj1zzx57m46788fjyq490cdpywfq-paperwork-2.1.1.drv' failed with exit code 1;
       last 10 log lines:
       > Executing pipInstallPhase
       > /build/source/paperwork-gtk/dist /build/source/paperwork-gtk
       > Processing ./paperwork-2.1.1-py3-none-any.whl
       > Requirement already satisfied: pycountry in /nix/store/bivrhi37ajrbg2wcy1v3vxfph57i5kxz-python3.10-pycountry-22.3.5/lib/python3.10/site-packages (from paperwork==2.1.1) (22.3.5)
       > Requirement already satisfied: paperwork-backend>=2.1.1 in /nix/store/azybgkq4i5v3z6pc5icdrz4aqlcwvss6-python3.10-paperwork-backend-2.1.1/lib/python3.10/site-packages (from paperwork==2.1.1) (2.1.1)
       > Requirement already satisfied: distro in /nix/store/agkyk49pnbf4f9va0a270y86rp48576m-python3.10-distro-1.8.0/lib/python3.10/site-packages (from paperwork==2.1.1) (1.8.0)
       > Requirement already satisfied: pyxdg>=0.25 in /nix/store/4fr6fjcqz28pvp605kcmbv5iakhgmd60-python3.10-pyxdg-0.28/lib/python3.10/site-packages (from paperwork==2.1.1) (0.28)
       > ERROR: Could not find a version that satisfies the requirement python-Levenshtein (from paperwork) (from versions: none)
       > ERROR: No matching distribution found for python-Levenshtein
       > 
       For full logs, run 'nix log /nix/store/g6c7zj1zzx57m46788fjyq490cdpywfq-paperwork-2.1.1.drv'.
```
