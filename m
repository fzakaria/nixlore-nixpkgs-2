From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: okular: build poppler with NSS to enable PDF signing
Date: Fri, 30 Apr 2021 19:57:33 +0000
Message-ID: <120928.c830347155@nixpkgs.nixlore.dev>
In-Reply-To: <120928@nixpkgs.nixlore.dev>
References: <120928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120928#issuecomment-830347155
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

doing a global `nixpkgs.config.packageOverrides` in your nixpkgs config.nix or redefine it in an overlay, such that the default value for the `withNss` flag is changed.
