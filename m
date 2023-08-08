From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.string: Deprecation error instead of warning
Date: Tue, 08 Aug 2023 12:57:04 +0000
Message-ID: <247848.c1669564081@nixpkgs.nixlore.dev>
In-Reply-To: <247848@nixpkgs.nixlore.dev>
References: <247848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247848#issuecomment-1669564081
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After this PR is merged, github actions of building NixOS manual fail because of existing usage of `types.string`. I have made a [PR](https://github.com/NixOS/nixpkgs/pull/247937) to change all of them so that NixOS manual can be built again.
