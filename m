From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] update cudatoolkit (11.3/11.4), cuddn and cutensor
Date: Sun, 07 Nov 2021 00:16:28 +0000
Message-ID: <137553.r799485589@nixpkgs.nixlore.dev>
In-Reply-To: <137553@nixpkgs.nixlore.dev>
References: <137553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137553#pullrequestreview-799485589
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Okay, this should be pretty low-impact since our default `cudatoolkit` is still 10.x. The new 11.x toolkits are functional, and the few packages that opt in to cudatoolkit_11 such as jaxlib and terra seem to be working as intended. Thanks for your patience :)

Reviewed-by: r-burns <r-burns@users.noreply.github.com>
