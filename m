From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CSGO and other 3d games broken in Steam by commit ...
Date: Sun, 12 Jul 2020 01:01:26 +0000
Message-ID: <90229.c657156838@nixpkgs.nixlore.dev>
In-Reply-To: <90229@nixpkgs.nixlore.dev>
References: <90229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90229#issuecomment-657156838
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jul1u5 Just to double check, you're sure there's not some other version in your path (i.e. from `nix-env -i` or such in the past)?

The nix channel commit you're on (8d05772134f) should include all relevant changes there, so it seems mostly likely there's either a different version in your path, or something weird going on.
