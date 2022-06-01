From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libidn2: hack to avoid referencing bootstrap tools
Date: Wed, 01 Jun 2022 17:37:13 +0000
Message-ID: <175785.c1143937029@nixpkgs.nixlore.dev>
In-Reply-To: <175785@nixpkgs.nixlore.dev>
References: <175785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175785#issuecomment-1143937029
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eh, well, the conflict is trivial to resolve, now I rather want this to be testable without a stdenv rebuild.

This approach is the best I could come with, though perhaps someone will have a better idea or some nits to improve in this PR.
