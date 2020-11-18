From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Treewide: change all occurrences of "name" to "pname-version"
Date: Wed, 18 Nov 2020 15:43:04 +0000
Message-ID: <104045.c729764911@nixpkgs.nixlore.dev>
In-Reply-To: <104045@nixpkgs.nixlore.dev>
References: <104045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104045#issuecomment-729764911
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh man, this will not be easy.

There are many "legitimate" uses of `name`in Nixpkgs, in the sense that merely changing a single file from `name` to `pname-version` triggers auxiliary functions defined elsewhere - and these functions use `name`!
