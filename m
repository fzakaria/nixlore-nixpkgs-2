From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodejs: switch from 14.x to 16.x to keep up with the lts release
Date: Tue, 26 Oct 2021 15:52:48 +0000
Message-ID: <142915.c952077330@nixpkgs.nixlore.dev>
In-Reply-To: <142915@nixpkgs.nixlore.dev>
References: <142915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142915#issuecomment-952077330
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is what I had in mind.
Doing a brief search, I see that many people in their nixos modules use `pkgs.nodejs` without specifying the version. Those are likely to break. This should wait until the 21.11 release, but after that, It seems good to me. (I'll have time to think about this, I will update if I find anything).
@billewanick we have to remember to fix the nodejs version for lemmy-ui.
