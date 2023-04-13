From: "trivialfis" <trivialfis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xgboost: 1.7.4 -> 1.7.5
Date: Thu, 13 Apr 2023 18:58:22 +0000
Message-ID: <224150.c1507470314@nixpkgs.nixlore.dev>
In-Reply-To: <224150@nixpkgs.nixlore.dev>
References: <224150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224150#issuecomment-1507470314
X-GitHub-Login: trivialfis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, the CUDA requirement is updated to 11.8 only for compatibility with xgboost's binary wheel pipeline. If it's causing too much trouble, a lower version (like 11.5) can be used instead. We haven't backported any CUDA feature related change to the 1.7.5 release.
