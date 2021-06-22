From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: replace termlib with socat
Date: Tue, 22 Jun 2021 09:07:58 +0000
Message-ID: <127763.rc656027573@nixpkgs.nixlore.dev>
In-Reply-To: <127763.patch.48aec70ea13a@nixpkgs.nixlore.dev>
References: <127763@nixpkgs.nixlore.dev> <127763.patch.48aec70ea13a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127763#discussion_r656027573
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -462,9 +462,10 @@ def shell_interact(self) -> None:
>          Should only be used during test development, not in the production test."""
>          self.connect()
>          self.log("Terminal is ready (there is no prompt):")

Is this still relevant?
