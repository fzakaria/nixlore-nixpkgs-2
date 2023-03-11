From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtwirediff: init at unstable-2022-01-15
Date: Sat, 11 Mar 2023 15:48:29 +0000
Message-ID: <216364.c1464939774@nixpkgs.nixlore.dev>
In-Reply-To: <216364@nixpkgs.nixlore.dev>
References: <216364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216364#issuecomment-1464939774
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@0x4A6F noticed while reviewing that the program only properly functions when having Wireshark installed. I couldn't just add it as buildInput because qtwirediff needs wireshark in its path. I used the same implemantation that ```pkgs/tools/security/credslayer/default.nix```
