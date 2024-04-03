From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.cnvkit: Change to use pytest and build on current master
Date: Wed, 03 Apr 2024 09:12:08 +0000
Message-ID: <231118.c2034000772@nixpkgs.nixlore.dev>
In-Reply-To: <231118@nixpkgs.nixlore.dev>
References: <231118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231118#issuecomment-2034000772
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@natsukium @jbedo It looks like cnvkit is unlikely to move to pomegranate >= 1.0.0 anytime soon. It's best that we either leave this change be, maintain 2 versions of pomegranate, or update pomegranate without any regard to cnvkit.
