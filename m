From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers.equinix: init at 1.5.0
Date: Fri, 24 Jun 2022 10:26:56 +0000
Message-ID: <177947.c1165435526@nixpkgs.nixlore.dev>
In-Reply-To: <177947@nixpkgs.nixlore.dev>
References: <177947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177947#issuecomment-1165435526
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What do you think of turning this around and passing the override directly to the mkTerraformProvider constructor somehow? `special-providers` is only containing a bunch of overrides and is mostly a historical artefact now.

Not sure I understand what you are proposing? The overrides need to go somewhere, I don't think trying to put them in json is a good idea. Doesn't that leave us with needing to have something like `special-providers` anyway?
