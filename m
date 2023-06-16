From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.frogmouth: httpx 0.24 compat
Date: Fri, 16 Jun 2023 14:15:20 +0000
Message-ID: <238033.c1594754919@nixpkgs.nixlore.dev>
In-Reply-To: <238033@nixpkgs.nixlore.dev>
References: <238033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238033#issuecomment-1594754919
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't we relax `httpx` for frogmouth in #237274 instead? I don't think we need to pull in the patch before the release just to ignore it with `pythonRelaxDeps`
