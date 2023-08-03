From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pharo: old -> 10.0.5
Date: Thu, 03 Aug 2023 07:36:56 +0000
Message-ID: <237892.r1560427801@nixpkgs.nixlore.dev>
In-Reply-To: <237892@nixpkgs.nixlore.dev>
References: <237892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237892#pullrequestreview-1560427801
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM now.

I see that you removed a bunch of entries (pharo-vms, pharo-cog32, etc etc)... shoudln't you add something in `aliases.nix` to let the users know that they doesn't exist anymore? And eventually a message in the release note ?
