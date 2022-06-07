From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: Allow user to override -target for clang
Date: Tue, 07 Jun 2022 21:40:23 +0000
Message-ID: <176152.c1149196086@nixpkgs.nixlore.dev>
In-Reply-To: <176152@nixpkgs.nixlore.dev>
References: <176152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176152#issuecomment-1149196086
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The if/elif chaining makes more sense in the other params handling further down (for paths) because of the extra conditionals. The if/elif I replaced had a few of them too but I think the nested case works just fine for them. I got rid of the `&& $isCxx = 0` because it doesn't really matter that we're setting `isCxx=1` if its already 1 anyway and that way we don't need to nest an if.
