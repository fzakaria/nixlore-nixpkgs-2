From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitin: 0.2.3 -> 0.2.5
Date: Sun, 05 Dec 2021 17:59:38 +0000
Message-ID: <124356.c986273696@nixpkgs.nixlore.dev>
In-Reply-To: <124356@nixpkgs.nixlore.dev>
References: <124356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124356#issuecomment-986273696
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, would need to adjust the patch again. In general I'd prefer to drop `gitin` completely. It depends on a precise `libgit2` version at all times and doesn't seem to be maintained actively at the moment (last commit in april).
