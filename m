From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minimal-bootstrap.coreutils: backport `uniq` stdio patch
Date: Mon, 22 May 2023 10:43:06 +0000
Message-ID: <233380.c1556987341@nixpkgs.nixlore.dev>
In-Reply-To: <233380@nixpkgs.nixlore.dev>
References: <233380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233380#issuecomment-1556987341
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@06kellyjac a subset of `./configure` scripts will use something like `sed "$sed_drop_objext" | sort | uniq`!
