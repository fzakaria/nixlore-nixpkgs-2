From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlsh: init at 4.11.0
Date: Thu, 27 Jul 2023 23:54:30 +0000
Message-ID: <245794.r1551022493@nixpkgs.nixlore.dev>
In-Reply-To: <245794@nixpkgs.nixlore.dev>
References: <245794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245794#pullrequestreview-1551022493
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about sharing the source with the python package?
I mean, we can add this tlsh to the inputs of the python derivation and add the line `inherit (tlsh) version src meta;`.
