From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/modules/config/pulseaudio: add support for custom ALSA paths and profiles
Date: Thu, 05 Nov 2020 07:39:42 +0000
Message-ID: <102691.c722201727@nixpkgs.nixlore.dev>
In-Reply-To: <102691@nixpkgs.nixlore.dev>
References: <102691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102691#issuecomment-722201727
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, this being mass rebuild means it should be targetted to staging.

It might also make sense to find the profiles under `XDG_DATA_DIRS` instead of introducing new variables.
