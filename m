From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use fetchFromGitHub when possible
Date: Tue, 11 May 2021 15:57:16 +0000
Message-ID: <122582.c838735038@nixpkgs.nixlore.dev>
In-Reply-To: <122582@nixpkgs.nixlore.dev>
References: <122582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122582#issuecomment-838735038
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm aware of at least gitea which uses fetchurl for the same reason. While I agree with your idea here it might make sense to add tests to your automation since there are probably a few more packages doing that for a valid reason.
