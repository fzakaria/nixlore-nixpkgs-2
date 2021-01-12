From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg: 2.2.26 -> 2.2.27
Date: Tue, 12 Jan 2021 01:31:05 +0000
Message-ID: <109051.c758333140@nixpkgs.nixlore.dev>
In-Reply-To: <109051@nixpkgs.nixlore.dev>
References: <109051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109051#issuecomment-758333140
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I skimmed over the description and just rebased it on staging based on the ofborg labels. I don't want to merge this into master because it is rebuilding almost everything and this will block merging of any PR for at least a day or even longer. If it introduces any regression early in the dependency chain we could get into real trouble.
