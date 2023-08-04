From: "al42and" <al42and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gromacs: update application description
Date: Fri, 04 Aug 2023 20:08:15 +0000
Message-ID: <247173.c1666119565@nixpkgs.nixlore.dev>
In-Reply-To: <247173@nixpkgs.nixlore.dev>
References: <247173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247173#issuecomment-1666119565
X-GitHub-Login: al42and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not a NixOS user; I initially wanted to open an issue, but a PR seemed to be an easier way to describe the requested change :) I can close this and open an issue instead if that's preferred.

If I understand you correctly, the problem is that updating an already installed package won't change its license metadata. GROMACS switched to LGPL >10 years ago (https://github.com/gromacs/gromacs/commit/e6cd064af2032c3e2c9b05dc95dd4651700d5691#diff-400d38e5cfee181230373a8b02d38f50271a5bf62c62410382efddb8e8b19e22); presumably, few enough people are troubled by the wrong license data, so I see little reason to overcomplicate things.
