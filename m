From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.catboost: 1.0.5 -> 1.2.2; build with cmake
Date: Thu, 28 Sep 2023 17:39:55 +0000
Message-ID: <235226.c1739753918@nixpkgs.nixlore.dev>
In-Reply-To: <235226@nixpkgs.nixlore.dev>
References: <235226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235226#issuecomment-1739753918
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 235226 --extra-nixpkgs-config '{ cudaCapabilities = [ "8.6" ]; cudaSupport = true; cudaForwardCompat = false; }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python310Packages.shap
- python310Packages.shap.dist

  6 packages built:

- catboost
- catboost.dev
- python310Packages.catboost
- python310Packages.catboost.dist
- python311Packages.catboost
- python311Packages.catboost.dist
