From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: added patch for declarative extension installation
Date: Tue, 04 Jul 2023 06:26:27 +0000
Message-ID: <188086.c1619577575@nixpkgs.nixlore.dev>
In-Reply-To: <188086@nixpkgs.nixlore.dev>
References: <188086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188086#issuecomment-1619577575
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ThinkChaos Yeah I've been playing around with something similar ~but there's no need to store the blobs url, i.e. you can just use the service/update2 URL directly~. It'd be nice to have the extensions in the nixpkgs repo, maybe similarly to the structure of `pkgs/development/node-packages`.
