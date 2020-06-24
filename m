From: "neonfuz" <neonfuz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaxg: Removed unstable from name
Date: Wed, 24 Jun 2020 19:32:30 +0000
Message-ID: <91406.c649023234@nixpkgs.nixlore.dev>
In-Reply-To: <91406@nixpkgs.nixlore.dev>
References: <91406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91406#issuecomment-649023234
X-GitHub-Login: neonfuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I already made a little bash function that I use, but it's a bit more hacky: `nixi() { nix-env -iA nixpkgs.$@; }`. May adopt that one, thanks.

Anyways since it seems the rest of nixos uses -unstable in this way I'll close this issue. Maybe I'll bug upstream to make a tag if it's really necessary.
