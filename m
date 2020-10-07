From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable evaluation broken on Hydra
Date: Wed, 07 Oct 2020 08:30:21 +0000
Message-ID: <99236.c704781000@nixpkgs.nixlore.dev>
In-Reply-To: <99236@nixpkgs.nixlore.dev>
References: <99236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99236#issuecomment-704781000
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect Hydra.nixos.org skips over that due to different settings; in its output I see:
```
error: "error: --- EvalError --- hydra-eval-jobs\nattempted to realize '/nix/store/4shyj8ckj7f6lxy5jvk0d9spx99dhgsi-apparmor-utils-2.13.4.drv' during evaluation but 'allow-import-from-derivation' is false"
```
(multiple times and lots of other things under so clearly it doesn't stop there)
