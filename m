From: "gdw2" <gdw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] logseq: add darwin platform
Date: Tue, 13 Sep 2022 17:05:03 +0000
Message-ID: <191091.c1245697177@nixpkgs.nixlore.dev>
In-Reply-To: <191091@nixpkgs.nixlore.dev>
References: <191091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191091#issuecomment-1245697177
X-GitHub-Login: gdw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is my first ever nix pkg contribution.  I added darwin by looking at what was done [here](https://github.com/NixOS/nixpkgs/blob/nixos-22.05/pkgs/applications/networking/instant-messengers/slack/default.nix#L81) and am very open to feedback.  

I'd like to update the pkg version to 0.8.6, but am not sure how to generate the sha for linux.  The only technique that worked for me for getting the `dmg` shaw was to try to build the derivation and then apply the feedback about the sha in the error message.  Because I don't have a linux machine to build on, I couldn't easily apply the same technique for the linux sha.
