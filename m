From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: completely remove types.loaOf
Date: Tue, 01 Sep 2020 10:32:08 +0000
Message-ID: <96042.c684751820@nixpkgs.nixlore.dev>
In-Reply-To: <96042@nixpkgs.nixlore.dev>
References: <96042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96042#issuecomment-684751820
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can drop the outermost `replace` if no other type adds `?` to the generated option name lika `loaOf` did in `getSubOptions`.
