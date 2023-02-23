From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add graphite-cli package
Date: Thu, 23 Feb 2023 20:55:58 +0000
Message-ID: <211604.c1442419586@nixpkgs.nixlore.dev>
In-Reply-To: <211604@nixpkgs.nixlore.dev>
References: <211604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211604#issuecomment-1442419586
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that this is already in nixpkgs under `nodePackages.graphite-cli`. Since this is a user-facing CLI tool, it would be nice to add it to the top level so hydra builds it though. So maybe just have an entry like `graphite-cli = nodePackages.graphite-cli` in all-packages?
