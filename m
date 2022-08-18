From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot: 3.4.4 -> 3.5
Date: Thu, 18 Aug 2022 16:05:49 +0000
Message-ID: <186692.c1219673705@nixpkgs.nixlore.dev>
In-Reply-To: <186692@nixpkgs.nixlore.dev>
References: <186692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186692#issuecomment-1219673705
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@leiserfg By rebasing, you have now broken Godot with this PR for people who's system is running alsa-plugins 1.2.6, but have made it work for people with alsa-plugins 1.2.7. This is because of the aforementioned impurity. The point of Nix is to identify impurities and fix them, so we should try to figure out if we can fix this.
