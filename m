From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agda: 2.6.2.2 -> 2.6.3
Date: Thu, 09 Feb 2023 15:05:11 +0000
Message-ID: <213896.c1424336035@nixpkgs.nixlore.dev>
In-Reply-To: <213896@nixpkgs.nixlore.dev>
References: <213896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213896#issuecomment-1424336035
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We cannot merge this now because it assumes that `haskellPackages.Agda_2_6_3` exists, which it does not on master. We need to wait for the next Hackage bump and then re-base this PR on `haskell-updates`, as discussed.

Drafting to avoid further confusion.
