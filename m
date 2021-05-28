From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows/nixos-manual.yml: add permisssions so action runs don't require approval
Date: Fri, 28 May 2021 09:17:32 +0000
Message-ID: <124586.c850278034@nixpkgs.nixlore.dev>
In-Reply-To: <124586@nixpkgs.nixlore.dev>
References: <124586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124586#issuecomment-850278034
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The action does build from a third party contributed code, but since permissions are all set to read-only (and that's sourced from the base branch) this should be fine.
