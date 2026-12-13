From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Sun, 13 Dec 2026 19:42:47 +0000
Message-ID: <547171.c7679085913@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#issuecomment-7679085913
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also want to leave the reference to this PR:
https://github.com/NixOS/nixpkgs/pull/569488

Which defines file secrets with the same consumer/provider idea For modular services.

I think these two PRs should converge in some sense, so we have only one way to define secrets in future NixOS and ideally it would be agnostic enough to get adapted into the wider nix ecosystem.

Any backend that does deployment, or handling of these secrets can then use this unified contract/interface
