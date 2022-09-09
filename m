From: "IllustratedMan-code" <IllustratedMan-code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bash not found when running nextflow project in NixOs
Date: Fri, 09 Sep 2022 19:03:53 +0000
Message-ID: <188221.c1242359552@nixpkgs.nixlore.dev>
In-Reply-To: <188221@nixpkgs.nixlore.dev>
References: <188221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188221#issuecomment-1242359552
X-GitHub-Login: IllustratedMan-code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It probably makes more sense to do some kind of [substitution](https://nixos.org/manual/nixpkgs/stable/#fun-substituteInPlace), but `buildFHSUserEnv` does seem to work.
