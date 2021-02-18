From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nmap-unfree: init at 7.91
Date: Thu, 18 Feb 2021 08:21:06 +0000
Message-ID: <113381.c781144674@nixpkgs.nixlore.dev>
In-Reply-To: <113381@nixpkgs.nixlore.dev>
References: <113381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113381#issuecomment-781144674
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wouldn't say that this PR fixes #105119, it does address one of the issues raised, so making sure to not close that issue would be nice. Because I still hope that the project itself come to some senses and stop using a custom license.

Merging this we'll still have an issue with having a version of nmap that becomes older and older over time, not getting patched for eventual problems and so on.

But I'm also not against this PR, since, if we have people that want to maintain a non-free attribute of nmap, that's fine. If people are willing to compile it for using it.
