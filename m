From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pyside2: 5.15.2 -> 5.15.5
Date: Tue, 21 Jun 2022 16:02:22 +0000
Message-ID: <178318.c1161955119@nixpkgs.nixlore.dev>
In-Reply-To: <178318@nixpkgs.nixlore.dev>
References: <178318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178318#issuecomment-1161955119
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

freecad is a new build failure, but we have #178259 (I'll rebase and update it when this PR is through) which updates it to 0.20 and solves the build.

tumpa is due to build failure in johnnycanencrypt, which was failing already before.
Maybe the build failure is related to the [Cargo.lock](https://github.com/NixOS/nixpkgs/blob/d427d9c8e40fcdae474bc91b7f6bed11c5db5a6c/pkgs/development/python-modules/johnnycanencrypt/Cargo.lock.patch), which is for 0.5.0 according to the commit message, while the package is 0.6.0.
