From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tubes: init at 0.2.0
Date: Sat, 07 Aug 2021 12:52:13 +0000
Message-ID: <132944.c894651034@nixpkgs.nixlore.dev>
In-Reply-To: <132944@nixpkgs.nixlore.dev>
References: <132944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132944#issuecomment-894651034
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW you don't **have** to do all of these as separate PRs. It's probably ok to just push them all onto the `twisted` PR.

(In some cases it's not _possible_ to do them cleanly as separate PRs because one of the downstream bumps will **only** work with the new version - so don't let this limit you)
