From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tests/plotinus, or NixOS environment variables can not be merged
Date: Tue, 15 Jun 2021 22:36:21 +0000
Message-ID: <122244.c861879929@nixpkgs.nixlore.dev>
In-Reply-To: <122244@nixpkgs.nixlore.dev>
References: <122244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122244#issuecomment-861879929
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that should work.

Ideally, we would remove the `apply` and only stringify the variables when actually passing them to shell rc file but that would be a BC break :crying_cat_face:
