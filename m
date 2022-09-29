From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mathematica: repeatedly having to add `Mathematica_13.1.0_BNDL_LINUX.sh` to nix store is annoying
Date: Thu, 29 Sep 2022 15:47:55 +0000
Message-ID: <192886.c1262472491@nixpkgs.nixlore.dev>
In-Reply-To: <192886@nixpkgs.nixlore.dev>
References: <192886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192886#issuecomment-1262472491
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The environment variable can be called whatever, even `TESTO_AYY_AYY` - as long as the installer is referenced _somewhere_, that should prevent Nix from garbage-collecting it 🙂 

(and environmental variables are just a low-hanging fruit to achieve this -- similarly to symlinks, as suggested by @tpwrules.)
