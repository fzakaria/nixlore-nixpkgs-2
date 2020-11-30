From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/pam: use structured settings for PAM configuration
Date: Mon, 30 Nov 2020 20:00:20 +0000
Message-ID: <105098.c736009898@nixpkgs.nixlore.dev>
In-Reply-To: <105098@nixpkgs.nixlore.dev>
References: <105098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105098#issuecomment-736009898
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think supporting nested rules via nix expressions is useful, because substack has semantic meaning that can't be emulated otherwise.

What about creating another PAM service that you then use in your substack?

> Similarly, supporting nested rules via direct paths is also useful, because people might have pre-written rules they just want to import.

Yes, that has to be supported, of course.
