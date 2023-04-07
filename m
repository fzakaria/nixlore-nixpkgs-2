From: "westlyroots" <westlyroots@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] armcord: 3.1.6 -> 3.1.7
Date: Fri, 07 Apr 2023 16:00:50 +0000
Message-ID: <224587.c1500416026@nixpkgs.nixlore.dev>
In-Reply-To: <224587@nixpkgs.nixlore.dev>
References: <224587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224587#issuecomment-1500416026
X-GitHub-Login: westlyroots
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried to build from your branch and there was a hash mismatch error.
>
> ```
> error: hash mismatch in fixed-output derivation '/nix/store/21klxx1dmvkklq5ppl7n8wvs03mjyair-ArmCord_3.1.7_amd64.deb.drv':
>          specified: sha256-WmPR+c36HKvpsV7T3VQ4scUX5SswqqwofXsJD1Aza+w=
>             got:    sha256-c0ejSivQbxpPUQ6P0YUya3q1EJ1yF4RFGur11BMwz3o=
> error: 1 dependencies of derivation '/nix/store/zy14bb518r310z5mqj6cfdrlja1y41cn-armcord-3.1.7.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/hqnh88ds413khl7q4r1qmkpisfj1zvl4-review-shell.drv' failed to build
> ```
>
> Could you confirm by running `nix-build <insert nixpkgs dir here> -A armcord`? If armcord is already installed you can add the `--check` option to the above command to force rebuilding.

I messed up and calculated the hashes incorrectly. After fixing it, it built fine and launched properly.
