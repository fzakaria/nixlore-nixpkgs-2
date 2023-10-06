From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow: 2.11.1 -> 2.13.0
Date: Fri, 06 Oct 2023 08:18:23 +0000
Message-ID: <255998.c1750176734@nixpkgs.nixlore.dev>
In-Reply-To: <255998@nixpkgs.nixlore.dev>
References: <255998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255998#issuecomment-1750176734
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now, it doesn't build for me:
```
/nix/store/9wx1cwcam98qgn3w5qywh5807pkdc4q0-abseil-cpp-20230125.3/include/absl/functional/internal/any_invocable.h:285:3: error: there are no arguments to 'ABSL_UNREACHABLE' that depend on a template parameter, so a declaration of 'ABSL_UNREACHABLE' must be available [-fpermissive]
  285 |   ABSL_UNREACHABLE();
      |   ^~~~~~~~~~~~~~~~
```
