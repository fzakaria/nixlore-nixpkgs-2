From: "notmysegv" <notmysegv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nx: init at 1.0.0
Date: Wed, 30 Nov 2022 09:42:32 +0000
Message-ID: <203635.c1331883638@nixpkgs.nixlore.dev>
In-Reply-To: <203635@nixpkgs.nixlore.dev>
References: <203635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203635#issuecomment-1331883638
X-GitHub-Login: notmysegv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ```
> > error: builder for '/nix/store/zj2hwwzdlm4wgdqy169f71ss7ldkwbqx-python3.10-randomname-0.1.5.drv' failed with exit code 2;
> >        last 10 log lines:
> >        >   File "<frozen importlib._bootstrap>", line 1050, in _gcd_import
> >        >   File "<frozen importlib._bootstrap>", line 1027, in _find_and_load
> >        >   File "<frozen importlib._bootstrap>", line 992, in _find_and_load_unlocked
> >        >   File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
> >        >   File "<frozen importlib._bootstrap>", line 1050, in _gcd_import
> >        >   File "<frozen importlib._bootstrap>", line 1027, in _find_and_load
> >        >   File "<frozen importlib._bootstrap>", line 1004, in _find_and_load_unlocked
> >        > ModuleNotFoundError: No module named 'setuptools'
> >        > 
> >        > 
> >        For full logs, run 'nix log /nix/store/zj2hwwzdlm4wgdqy169f71ss7ldkwbqx-python3.10-randomname-0.1.5.drv'.
> > error: 1 dependencies of derivation '/nix/store/q92k9gh82vk303wcikw6vcjsd8yb63lp-python3.10-nx-1.0.0.drv' failed to build
> > ```
>
> That's... strange? That's the behaviour I've seen with Wheels disabled, which is why I've set preferWheels in the derivation. It's built fine on my PC and OfBorg seems to be happy too... 🤔

Also to note - this has now been tested on both standard NixOS aarch64 and nix-on-droid
