From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libreoffice: Adds Darwin
Date: Sat, 29 Jan 2022 20:45:14 +0000
Message-ID: <157010.c1024983219@nixpkgs.nixlore.dev>
In-Reply-To: <157010@nixpkgs.nixlore.dev>
References: <157010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157010#issuecomment-1024983219
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle Thanks for the reminder. I fixed it.

After looking at it again, I don't like the unnecessary and implicit dependency to the wrapper.nix file for darwin.

Splitting the darwin version in its own file would solve that, I guess.
