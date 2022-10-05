From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] premake5: 5.0.0-alpha12 -> 5.0.0-beta2
Date: Wed, 05 Oct 2022 16:54:55 +0000
Message-ID: <169328.c1268688810@nixpkgs.nixlore.dev>
In-Reply-To: <169328@nixpkgs.nixlore.dev>
References: <169328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169328#issuecomment-1268688810
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just mark it `meta.broken = stdenv.isDarwin && stdenv.isAarch64` (or something like that). Cause the bump doesn't appear to help. Is useful to mark the failure in a comment above.
