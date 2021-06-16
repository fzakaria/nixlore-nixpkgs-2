From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-21.05] Bump my packages
Date: Wed, 16 Jun 2021 13:31:26 +0000
Message-ID: <127089.c862382768@nixpkgs.nixlore.dev>
In-Reply-To: <127089@nixpkgs.nixlore.dev>
References: <127089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127089#issuecomment-862382768
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll admit, I tagged it for backporting out of convention and didn't think too much of it, thanks for questioning it.

I think `ptcollab: 0.4.0 -> 0.4.1` should be uncontroversial, that's just a patch release with bug fixes. None of the other changes are patch releases or security-relevant though, so they prolly shouldn't be backported.

I'll close this and manually backport the ptcollab bump. Sorry for the noise & questionable backport attempt… :cold_sweat:.
