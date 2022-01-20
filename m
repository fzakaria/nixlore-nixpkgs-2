From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/activation-script: ensure gcroots dir exists
Date: Thu, 20 Jan 2022 19:44:05 +0000
Message-ID: <155922.r858727359@nixpkgs.nixlore.dev>
In-Reply-To: <155922@nixpkgs.nixlore.dev>
References: <155922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155922#pullrequestreview-858727359
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I would have preferred this to be solved with yet another tmpfiles rule but it turns out that tmpfiles are created **after** the activation script was run so this is a good solution.

Reviewed-by: dasJ <dasJ@users.noreply.github.com>
