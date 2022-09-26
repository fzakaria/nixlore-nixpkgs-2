From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ocamlPackages.git: 3.5.0 -> 3.9.1
Date: Mon, 26 Sep 2022 12:22:50 +0000
Message-ID: <188389.c1257953434@nixpkgs.nixlore.dev>
In-Reply-To: <188389@nixpkgs.nixlore.dev>
References: <188389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188389#issuecomment-1257953434
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 188389` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- ligo

  10 packages built:

- comby
- dune-release
- jackline
- libbap
- liquidsoap
- python310Packages.bap
- python39Packages.bap
- soupault
- stog
- wayland-proxy-virtwl

On Ligo:
  * Ligo builds succesfully at master. This PR seems to break it.
    ![image](https://user-images.githubusercontent.com/5861043/192277385-5dad4df3-d349-49d2-95d0-c16003e8d0fd.png)
    logs: https://termbin.com/wus6
