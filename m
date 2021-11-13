From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree: cleanup, take maintainership
Date: Sat, 13 Nov 2021 23:58:26 +0000
Message-ID: <145647.c968177410@nixpkgs.nixlore.dev>
In-Reply-To: <145647@nixpkgs.nixlore.dev>
References: <145647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145647#issuecomment-968177410
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

given that `CFLAGS` contains spaces it must go in `makeFlagsArray`:
>You must use [`makeFlagsArray`] instead of `makeFlags` if the arguments contain spaces
https://nixos.org/manual/nixpkgs/stable/#var-stdenv-makeFlagsArray
