From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubioath-desktop: 5.0.4 -> 5.0.5
Date: Fri, 16 Apr 2021 18:44:49 +0000
Message-ID: <119639.c821455357@nixpkgs.nixlore.dev>
In-Reply-To: <119639@nixpkgs.nixlore.dev>
References: <119639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119639#issuecomment-821455357
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119639` at dba0cfb2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- yubioath-desktop

  1 suggestion:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'Icon=yubioath' doesn't match anything in file '/nix/store/pv66nv4ac1rdsd3cgi4pzi8xrwdzg7wf-yubioath-desktop-5.0.5/share/applications/com.yubico.yubioath.desktop'
Near pkgs/applications/misc/yubioath-desktop/default.nix:51:0:
```
   |
51 |     description = "Yubico Authenticator";
   | ^
```
