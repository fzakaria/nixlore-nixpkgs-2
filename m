From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pash: remove
Date: Sat, 16 Sep 2023 14:21:36 +0000
Message-ID: <255380.c1722240656@nixpkgs.nixlore.dev>
In-Reply-To: <255380@nixpkgs.nixlore.dev>
References: <255380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255380#issuecomment-1722240656
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- I believe removals should be backported. Removing old and unmaintained software is good for a "long term support" release
  - currently nixpkgs has no clear LTS policy, but I think 1 year is our current threshold

- pash is archived since 2019; therefore this modification in nixpkgs is at least 4 years and 8 releases too late.

- since it is so old and unmaintained, it can be considereded a security concern, and security concerns are covered by backporting guidelines

- powershell is supported by Nixpkgs since the latest stable, therefore people on stable channel can update their workflows to use powershell instead of pash
