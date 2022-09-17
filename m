From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve: use originalSrc for nixpkgs-update bot
Date: Sat, 17 Sep 2022 20:40:23 +0000
Message-ID: <191354.c1250137363@nixpkgs.nixlore.dev>
In-Reply-To: <191354@nixpkgs.nixlore.dev>
References: <191354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191354#issuecomment-1250137363
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ended up going with your suggestion to see about fixing this at the nixpkgs-update level in ryantm/nixpkgs-update#324.

This PR no longer engages in misleading sourcery--it uses a new attr that shouldn't be load-bearing in Nix or nixpkgs. :)
