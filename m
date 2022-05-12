From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nvidia-open: init at 515.43.04
Date: Thu, 12 May 2022 12:18:19 +0000
Message-ID: <172660.c1124920943@nixpkgs.nixlore.dev>
In-Reply-To: <172660@nixpkgs.nixlore.dev>
References: <172660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172660#issuecomment-1124920943
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I actually get the ofborg thing locally too, if I `nix flake check`:

```
error: builder for '/nix/store/fj9s3c6k7chcrdf0njjs9bfmmssim4qc-nixpkgs-release-checks.drv' failed with exit code 1;
       last 10 log lines:
       >           350|
       >
       >        … while evaluating the attribute 'beta.open'
       >
       >        at /nix/store/qcw97gnqams3vm3gqz6avhmg864m2p98-source/pkgs/os-specific/linux/nvidia-x11/default.nix:32:3:
       >
       >            31|
       >            32|   beta = generic {
       >              |   ^
       >            33|     version = "515.43.04";
       For full logs, run 'nix log /nix/store/fj9s3c6k7chcrdf0njjs9bfmmssim4qc-nixpkgs-release-checks.drv
```


...but I've just lost the logs, so I'll have to run it again
