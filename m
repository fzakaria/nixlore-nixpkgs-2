From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users-groups: createHome: Ensure HOME permissions, fix description
Date: Wed, 16 Dec 2020 15:03:26 +0000
Message-ID: <106995.c746434388@nixpkgs.nixlore.dev>
In-Reply-To: <106995@nixpkgs.nixlore.dev>
References: <106995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106995#issuecomment-746434388
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand that I could manually create accounts, but I'm not interested in that. I'm interested in running NixOS with `users.mutableUsers = false;` and **choosing** what permissions I want on my home directories.

To clarify - I like `0700` as a default, but I would like the option to choose (and in some cases I *need* the option to choose).
