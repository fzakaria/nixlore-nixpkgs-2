From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: make `poolSettings` properly overridable
Date: Fri, 23 Jul 2021 15:49:23 +0000
Message-ID: <131248.c885732042@nixpkgs.nixlore.dev>
In-Reply-To: <131248@nixpkgs.nixlore.dev>
References: <131248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131248#issuecomment-885732042
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What happens when I specify `"pm" = "ondemand";` or `"pm" = "static";`? It was a very explicit design decision to toss out all values if the sysadmin specifies anything. I would almost advocate not providing defaults at all, forcing the sysadmin to fill in values... except I love how NixOS always has minimal working examples.
