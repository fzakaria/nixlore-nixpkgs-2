From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.box: 3.16.0 -> 4.1.0
Date: Mon, 07 Nov 2022 16:46:08 +0000
Message-ID: <198834.c1305890015@nixpkgs.nixlore.dev>
In-Reply-To: <198834@nixpkgs.nixlore.dev>
References: <198834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198834#issuecomment-1305890015
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would recommend always reviewing the changes before merging any updates:

- https://github.com/box-project/box/releases/tag/4.0.0 contains several BC breaks, including https://github.com/box-project/box/commit/6dcfac9f0baf73b541cd95f8d547cbf84fbbe28f, which broke https://github.com/NixOS/nixpkgs/issues/199994
- https://github.com/box-project/box/releases/tag/4.0.1
- https://github.com/box-project/box/releases/tag/4.0.2
- https://github.com/box-project/box/releases/tag/4.1.0
