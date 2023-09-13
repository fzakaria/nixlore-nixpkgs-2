From: "Lyndeno" <Lyndeno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openexr_3: 3.1.10 -> 3.2.0
Date: Wed, 13 Sep 2023 18:28:31 +0000
Message-ID: <254764.c1718118880@nixpkgs.nixlore.dev>
In-Reply-To: <254764@nixpkgs.nixlore.dev>
References: <254764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254764#issuecomment-1718118880
X-GitHub-Login: Lyndeno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, ran into a build problem when trying to rebuild NixOS with:
```nix
nixpkgs.localSystem = {
  gcc.arch = "znver3";
  gcc.tune = "znver3";
  system = "x86_64-linux";
};
```

I can retest once this version hits unstable.
