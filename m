From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] lisp-modules: replace with an implementation based on github:uthar/nix-cl
Date: Sun, 02 Apr 2023 08:56:08 +0000
Message-ID: <218870.c1493270253@nixpkgs.nixlore.dev>
In-Reply-To: <218870@nixpkgs.nixlore.dev>
References: <218870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218870#issuecomment-1493270253
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>But adding throws would make the current stuff unusable already. How about keeping the old stuff as it is? Only keeping the deprecation notice in release notes, and then adding the throws in 23.11 ?

23.05: deprecate in Release notes and code comments
23.11: throw and rename for those inattentive
24.05: truly drop

? 

Even better in my opinion…
