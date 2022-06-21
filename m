From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtk: unbreak on darwin using VTK_VERSIONED_INSTALL
Date: Tue, 21 Jun 2022 01:52:32 +0000
Message-ID: <178291.c1161080876@nixpkgs.nixlore.dev>
In-Reply-To: <178291@nixpkgs.nixlore.dev>
References: <178291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178291#issuecomment-1161080876
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This changes behaviour (no more headers placed directly in `$out/include`, and the option doesn't even have an effect on vtk 8.x and 7.x), and may break rtabmap. cc @ckiee
