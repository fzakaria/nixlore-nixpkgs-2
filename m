From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager-openconnect: 1.2.8 -> 1.2.10
Date: Fri, 19 May 2023 12:31:22 +0000
Message-ID: <232649.c1554503383@nixpkgs.nixlore.dev>
In-Reply-To: <232649@nixpkgs.nixlore.dev>
References: <232649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232649#issuecomment-1554503383
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've moved `gtk3` back into `buildInputs` only included `withGnome` since networkmanager-openconnect only needs it itself if configured that way, regardless of whether webkitgtk needs it.
