From: "andreisergiu98" <andreisergiu98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radarr: 0.2.0.1504 -> 3.0.2.4552
Date: Wed, 24 Mar 2021 16:00:50 +0000
Message-ID: <115938.c805949804@nixpkgs.nixlore.dev>
In-Reply-To: <115938@nixpkgs.nixlore.dev>
References: <115938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115938#issuecomment-805949804
X-GitHub-Login: andreisergiu98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done! I squashed commits together and I installed nix on my system so I could test the script. It updates the derivation correctly. 

@ryantm so after the script modifies the derivation **r-ryantm** will handle everything else right? I am asking because I found some scripts that also created commit messages.

I think this should be everything. Merge? :D

Edit: Regarding the second force push, I changed this `currentVersion=$(nix eval --raw...` to `currentVersion=$(cd $dirname && nix eval --raw...` because I was not sure from which directory is the script called.
