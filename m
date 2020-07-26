From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/docker: fix customisation-layer for streamLayeredImage (MacOS)
Date: Sun, 26 Jul 2020 23:21:21 +0000
Message-ID: <93601.c664053585@nixpkgs.nixlore.dev>
In-Reply-To: <93601@nixpkgs.nixlore.dev>
References: <93601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93601#issuecomment-664053585
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I understand the intention here, but the `*` glob would usually silently fail to match `.hidden` files, and it would error on an empty list, so it feels a bit risky overall. Perhaps a different formulation is possible?
