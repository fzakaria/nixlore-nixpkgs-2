From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushell: fix Darwin build
Date: Mon, 14 Sep 2020 08:21:30 +0000
Message-ID: <97943.c691900717@nixpkgs.nixlore.dev>
In-Reply-To: <97943@nixpkgs.nixlore.dev>
References: <97943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97943#issuecomment-691900717
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is probably still necessary to add the zlib dependency. But since the change in staging modifies stdenv, it will probably require a lot of rebuilds to try. Maybe we should pick this up again when staging is merged into master?
