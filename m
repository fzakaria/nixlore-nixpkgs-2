From: "savannidgerinel" <savannidgerinel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 1password-gui: 8.5.0 -> 8.6.0
Date: Tue, 22 Mar 2022 12:49:47 +0000
Message-ID: <164468.c1075135223@nixpkgs.nixlore.dev>
In-Reply-To: <164468@nixpkgs.nixlore.dev>
References: <164468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164468#issuecomment-1075135223
X-GitHub-Login: savannidgerinel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is the plan for this one that everyone should override the package with their own `polkitPolicyOwners`?

If you are installing directly, yes. If you are installing from the upcoming nixos module, it will be a field that you have to list names into, but the module will handle the necessary overrides.
