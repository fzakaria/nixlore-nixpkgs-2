From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bonsai: init at 1.0.2
Date: Mon, 27 Nov 2023 01:53:41 +0000
Message-ID: <233892.c1827010523@nixpkgs.nixlore.dev>
In-Reply-To: <233892@nixpkgs.nixlore.dev>
References: <233892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233892#issuecomment-1827010523
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

updated to bonsai 1.0.2, and the hare-ev/hare-json dependencies alongside that (and redeployed, works as expected). this is possible because nixpkgs updated hare/harec recently to a version compatible with 1.0.2.

the diff should look about the same. i took the liberty to add the necessary hare flags to support cross-compilation while i was at it though (i think the flags for that can be added to the hare setup hook, after we verify it works with the other hare packages).
