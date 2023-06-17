From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: Separate cache and unwrapped derivations
Date: Sat, 17 Jun 2023 08:20:58 +0000
Message-ID: <238177.r1484717513@nixpkgs.nixlore.dev>
In-Reply-To: <238177@nixpkgs.nixlore.dev>
References: <238177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238177#pullrequestreview-1484717513
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not a fan of this method (see my other comments), but I can live with it.

Have we considered the alternative option of keeping Flutter and the artifact directory as separate derivations, and then copying it all into the one directory with `runCommand` instead of using symlinks?
