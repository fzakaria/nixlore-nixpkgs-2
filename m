From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pleroma: init at 2.3.50
Date: Mon, 07 Jun 2021 00:29:15 +0000
Message-ID: <125934.c855493603@nixpkgs.nixlore.dev>
In-Reply-To: <125934@nixpkgs.nixlore.dev>
References: <125934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125934#issuecomment-855493603
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some small nits
- How about running nixpkgs-fmt on mix.nix ? I know the defaullt format of mix.nix uses tabs, but just so we agree.
- How about using substituteInPlace instead of sed ? I find it a bit clearer, but I know it's a matter of preference so no worries if you would rather use sed.
