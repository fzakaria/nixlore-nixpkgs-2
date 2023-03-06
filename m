From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r-modules: Replace MRAN with Posit
Date: Mon, 06 Mar 2023 10:07:11 +0000
Message-ID: <219275.c1455837534@nixpkgs.nixlore.dev>
In-Reply-To: <219275@nixpkgs.nixlore.dev>
References: <219275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219275#issuecomment-1455837534
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It probably failed because you updated on the weekend. Posit only updates Monday through Friday, and some days are missed. Posit also has a /latest endpoint, which, I believe, grabs whatever is the latest. Would that be better? I was originally trying to avoid chance to generate-r-packages.R.
