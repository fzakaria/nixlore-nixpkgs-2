From: "garaiza-93" <garaiza-93@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steamtinkerlaunch: Missing `xxd` dependency and write protections
Date: Wed, 07 Jun 2023 02:33:21 +0000
Message-ID: <226086.c1579774940@nixpkgs.nixlore.dev>
In-Reply-To: <226086@nixpkgs.nixlore.dev>
References: <226086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226086#issuecomment-1579774940
X-GitHub-Login: garaiza-93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'm spending some time on finding out where in the source lang files are created and deleted. it may be a nix store thing, and maybe a substitution can be done to preserve write permissions, or to skip deletion entirely.
