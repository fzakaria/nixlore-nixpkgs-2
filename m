From: "Nintron27" <Nintron27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Shopify-cli 3.x
Date: Wed, 07 Jun 2023 14:23:35 +0000
Message-ID: <215520.c1580932856@nixpkgs.nixlore.dev>
In-Reply-To: <215520@nixpkgs.nixlore.dev>
References: <215520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215520#issuecomment-1580932856
X-GitHub-Login: Nintron27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Node package `nixpkgs#nodePackages."@shopify/cli"` is non-functional. It was never tested past just a basic version command. Attempting to spin up a theme or do anything else isn't possible because the Ruby dependencies and the theme dependency aren't there either.
