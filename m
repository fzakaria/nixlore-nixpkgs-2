From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] input-remapper: init at unstable-2022-02-09 (and add nixos module)
Date: Wed, 09 Feb 2022 15:18:13 +0000
Message-ID: <155290.c1033872112@nixpkgs.nixlore.dev>
In-Reply-To: <155290@nixpkgs.nixlore.dev>
References: <155290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155290#issuecomment-1033872112
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to use #119942 to make overriding the version work properly without having extra args to the package but it looks like that isn't going to get merged soon.

I'd prefer to keep the `input_remapper_*` args for now as other approaches don't allow for overriding easily.

Original forum discussion I took this idea from: https://discourse.nixos.org/t/avoid-rec-expresions-in-nixpkgs/8293/7?u=lun
