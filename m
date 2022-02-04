From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] murmur: Deprecate old name
Date: Fri, 04 Feb 2022 19:14:58 +0000
Message-ID: <140147.c1030276520@nixpkgs.nixlore.dev>
In-Reply-To: <140147@nixpkgs.nixlore.dev>
References: <140147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140147#issuecomment-1030276520
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Rebased. Fixed Pulseaudio & Pipewire support. Mumble is dynamically loading the libs.

[qt5.mkDerivation might already provide a wrapper you can use for this](https://github.com/arcnmx/nixexprs/blob/95d744c4c23416ab01e7909fb7f3746e83c725b9/pkgs/customized/default.nix#L309-L311) - would it be double-wrapped otherwise?

EDIT: nevermind ignore me, I actually forget what needed `qt5.wrapQtAppsHook` but if it works without it, kind of irrelevant... probably was a 1.5 thing
