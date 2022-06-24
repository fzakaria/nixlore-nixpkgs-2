From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers.equinix: init at 1.5.0
Date: Fri, 24 Jun 2022 10:11:48 +0000
Message-ID: <177947.c1165423517@nixpkgs.nixlore.dev>
In-Reply-To: <177947@nixpkgs.nixlore.dev>
References: <177947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177947#issuecomment-1165423517
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There must be a reference to the original derivation somewhere (but I couldn't find it).

What do you think of turning this around and passing the override directly to the mkTerraformProvider constructor somehow? `special-providers` is only containing a bunch of overrides and is mostly a historical artefact now.
