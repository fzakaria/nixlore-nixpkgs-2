From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shellhub-agent: add update.sh script
Date: Thu, 31 Dec 2020 22:18:15 +0000
Message-ID: <108080.r560555262@nixpkgs.nixlore.dev>
In-Reply-To: <108080@nixpkgs.nixlore.dev>
References: <108080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108080#pullrequestreview-560555262
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

genericUpdater does most of this and can easily be added in a few lines. Please use this.

Also there is nix-update  which can do this in one command without any extra scripts like so: ``nix-update shellhub-agent``
