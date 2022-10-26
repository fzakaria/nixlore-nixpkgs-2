From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: add --specialization option to nixos-rebuild
Date: Wed, 26 Oct 2022 15:25:39 +0000
Message-ID: <174065.c1292221296@nixpkgs.nixlore.dev>
In-Reply-To: <174065@nixpkgs.nixlore.dev>
References: <174065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174065#issuecomment-1292221296
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

imo it'd be nice if running a specialization created an envvar, say, `NIXOS_SPECIALIZATION=specialization-name` that would get automatically picked-up during `nixos-rebuild` (as a default value for `--specialization`).

I'll try preparing a proof of concept within a few weeks 🙂
