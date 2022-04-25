From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libarchive: enable tests
Date: Mon, 25 Apr 2022 19:30:00 +0000
Message-ID: <169051.c1108956836@nixpkgs.nixlore.dev>
In-Reply-To: <169051@nixpkgs.nixlore.dev>
References: <169051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169051#issuecomment-1108956836
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should probably disable it on all platforms so we don't have to rely on the fs supporting this.

This is an area we don't think about when it comes to reproducibility I guess - the filesystem used by the builder.
