From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchFromGithub fails with `fatal: reference is not a tree`
Date: Sun, 09 Aug 2020 14:45:42 +0000
Message-ID: <94951.c671060700@nixpkgs.nixlore.dev>
In-Reply-To: <94951@nixpkgs.nixlore.dev>
References: <94951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94951#issuecomment-671060700
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like an issue of included submodule `hopscotch-map`. However, the upstream repo does contain the referenced commit: https://github.com/peterrudenko/hopscotch-map/commit/29030f55ca518bb1be5113ab0a8e134772024a9d
