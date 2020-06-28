From: "sarahzrf" <sarahzrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixed syntax errors in ihaskell wrapper
Date: Sun, 28 Jun 2020 14:16:53 +0000
Message-ID: <91640.c650767024@nixpkgs.nixlore.dev>
In-Reply-To: <91640@nixpkgs.nixlore.dev>
References: <91640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91640#issuecomment-650767024
X-GitHub-Login: sarahzrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The breakage seems to have been introduced in https://github.com/NixOS/nixpkgs/commit/e20f308b8e53aad75e61ebbd211d6cdd92592b97, although the single quotes around the `:` in `PATH` seem to have been there since https://github.com/NixOS/nixpkgs/commit/43a62b66d0175b10fd3cc6f1fabdec9d205c171c. Still, I'm pretty sure the latter is wrong too.
