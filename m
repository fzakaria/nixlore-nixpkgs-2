From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/test-driver: add wait_before_entry
Date: Thu, 28 Apr 2022 14:36:53 +0000
Message-ID: <170636.c1112287707@nixpkgs.nixlore.dev>
In-Reply-To: <170636@nixpkgs.nixlore.dev>
References: <170636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170636#issuecomment-1112287707
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, do i understand correctly that this PR adds the new feature that the `with some_condition:` bracket feature now also waits *until* this condition is true for the first time and *then* watches its truth state (like before)?
