From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squeezelite: 1.9.9.1419 -> 1.9.9.1428
Date: Thu, 06 Apr 2023 23:52:41 +0000
Message-ID: <224887.r1375691722@nixpkgs.nixlore.dev>
In-Reply-To: <224887@nixpkgs.nixlore.dev>
References: <224887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224887#pullrequestreview-1375691722
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The update script assumes it is run from the root of the nixpkgs tree, which is cautioned against in the manual in the note at https://nixos.org/manual/nixpkgs/unstable/#var-passthru-updateScript-execution, but it's not that big of a deal given I'm pretty sure most of the custom update scripts assume it and any reasonable automated tool that will run them does so from the nixpkgs root

Reviewed-by: lilyinstarlight <lilyinstarlight@users.noreply.github.com>
