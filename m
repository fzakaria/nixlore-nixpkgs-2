From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bump R packages
Date: Thu, 06 May 2021 00:48:47 +0000
Message-ID: <121819.c833145860@nixpkgs.nixlore.dev>
In-Reply-To: <121819@nixpkgs.nixlore.dev>
References: <121819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121819#issuecomment-833145860
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you bump bioconductor to 3.12 (line 6 of `generate-r-packages.R`) and regenerate the bioc package sets? That's the correct version to use against our R 4.0.4 and would be good to update bioc aswell so that we have versions matching.
