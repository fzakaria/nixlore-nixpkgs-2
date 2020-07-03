From: "DIzFer" <DIzFer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/users-groups: do not check validity of special hashes
Date: Fri, 03 Jul 2020 18:53:23 +0000
Message-ID: <91238.c653648947@nixpkgs.nixlore.dev>
In-Reply-To: <91238@nixpkgs.nixlore.dev>
References: <91238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91238#issuecomment-653648947
X-GitHub-Login: DIzFer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I seem to not understand what this PR is achieving on my system: I'm now getting the intended warning for a `hashedPassword == "!"`... which is exactly what I expect `users.users.root.hashedPasswords` to be. Am I expected (and doomed) to ignore a warning on every rebuild until the end of times?
