From: "jdheyburn" <jdheyburn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to use old versions of terraform
Date: Sun, 12 Mar 2023 09:29:06 +0000
Message-ID: <218617.c1465138050@nixpkgs.nixlore.dev>
In-Reply-To: <218617@nixpkgs.nixlore.dev>
References: <218617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218617#issuecomment-1465138050
X-GitHub-Login: jdheyburn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to build an old terraform version on nix-darwin, but I get this error - sharing in case anyone has any suggestions.

```
these 12 derivations will be built:
  /nix/store/49m6nc54cfs7f70mz4i030ld4dqkp3sf-terraform-1.0.4-go-modules.drv
  /nix/store/1cs28w9hg397myacnf58zmnw94yzxb9s-terraform-1.0.4.drv
  /nix/store/99nmv3y8rhaf7i3lcycfw9yld2ppynyk-home-manager-path.drv
  /nix/store/1j2glnaixls8vbjvjfbxx1glzdrjvnwb-user-environment.drv
  /nix/store/r6025hcs9rpv84pdhc9c904yp1dr10b4-home-manager-applications.drv
  /nix/store/7izw7amvcrcr6qkhnhqg9f52jp923hsj-home-manager-files.drv
  /nix/store/lmmb8mfh69626pgxw7nc96c035r865rs-home-manager-fonts.drv
  /nix/store/940x3rwdnybv9lfb9lskc0qbw8hs7y8h-activation-script.drv
  /nix/store/48z1l0i6zfb9d61ki08rx8v997zqmbq4-home-manager-generation.drv
  /nix/store/7n9wgpznxrk2xraasn69w1184vld4slr-etc.drv
  /nix/store/vvs24f9i7s019f2pvgmh9nxlk6gk2nbw-activation-joseph.heyburn.drv
  /nix/store/6w98ch9zcai7p8p0gk8y7skd6cdc1lkv-darwin-system-23.05.20230307.c707238+darwin4.87b9d09.drv
Password:
don't know how to build these paths:
  /nix/store/6pjc5rj6nixmni08m519jp776xgzpcy8-darwin-system-23.05.20230307.c707238+darwin4.87b9d09
error: build of '/nix/store/6pjc5rj6nixmni08m519jp776xgzpcy8-darwin-system-23.05.20230307.c707238+darwin4.87b9d09' failed
```
