From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromBittorrent: init
Date: Thu, 19 Oct 2023 19:57:12 +0000
Message-ID: <212930.c1771619750@nixpkgs.nixlore.dev>
In-Reply-To: <212930@nixpkgs.nixlore.dev>
References: <212930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212930#issuecomment-1771619750
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned here https://github.com/NixOS/nixpkgs/pull/212930#issuecomment-1436011059, I think we could make a `config.services.seed-nixpkgs.enable = true` which seeds all of the FODs in Nixpkgs that uses `fetchFromBittorrent`.
