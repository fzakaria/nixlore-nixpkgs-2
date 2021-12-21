From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solr: 8.6.3 -> 8.9.0
Date: Tue, 21 Dec 2021 20:00:24 +0000
Message-ID: <120556.c999057072@nixpkgs.nixlore.dev>
In-Reply-To: <120556@nixpkgs.nixlore.dev>
References: <120556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120556#issuecomment-999057072
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I *think* the test fails because it copies some config file (the managed-schema file) from the nixos store and therefore it's read only. It has a creation date of 1970 so I think it's from the nix store.
