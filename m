From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some builds fail with invalid gcc flag "-Xarch_x86_64" (Linux+CMake+PCH)
Date: Sat, 08 Aug 2020 10:06:58 +0000
Message-ID: <94905.c670853830@nixpkgs.nixlore.dev>
In-Reply-To: <94905@nixpkgs.nixlore.dev>
References: <94905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94905#issuecomment-670853830
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing Hydra build: https://hydra.nixos.org/build/124793339

This is most likely due to the same problem as in https://github.com/NixOS/nixpkgs/pull/93761#issuecomment-670463209 and should affect multiple packages.

From the investigation of @orivej it seems to be caused by a recent CMake update (#93886).
