From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hplip: fix hp-setup crash by adding proper NixOS PPD search path
Date: Sat, 09 Jan 2021 18:17:01 +0000
Message-ID: <108830.c757346153@nixpkgs.nixlore.dev>
In-Reply-To: <108830@nixpkgs.nixlore.dev>
References: <108830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108830#issuecomment-757346153
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, this should ideally be `substituteAll` on patches with placeholders, like done here:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/build-managers/bazel/bazel_3/default.nix#L185
