From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixFlakes: enable flakes
Date: Wed, 05 May 2021 18:16:13 +0000
Message-ID: <120141.c832904952@nixpkgs.nixlore.dev>
In-Reply-To: <120141@nixpkgs.nixlore.dev>
References: <120141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120141#issuecomment-832904952
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really like this proposal. I think its great UX for a user to be able to get into a shell with flakes completely ready.
Theres currently an annoying first step to get started with flakes. You have to enable the experimental feature and install nixUnstable before you can rebuild a system with proper nix flakes support. This PR would let all that be done in one nix shell command.
