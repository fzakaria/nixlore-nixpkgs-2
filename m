From: "cript0nauta" <cript0nauta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/miniflux: add database.* options
Date: Thu, 01 Apr 2021 21:02:38 +0000
Message-ID: <108906.r626642737@nixpkgs.nixlore.dev>
In-Reply-To: <108906@nixpkgs.nixlore.dev>
References: <108906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108906#pullrequestreview-626642737
X-GitHub-Login: cript0nauta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anyway, I don't see an attack surface useful to a malicious user. And in the case a password just has special characters, the worst case will be miniflux failing to start. Because the default password doesn't have special characters, it is unlikely that this change will cause a regression. In my opinion, it is good enough for merging.
