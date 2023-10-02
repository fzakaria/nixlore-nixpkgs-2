From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bcachefs: 2023-06-28 -> 2023-09-22
Date: Mon, 02 Oct 2023 16:47:53 +0000
Message-ID: <256638.c1743374400@nixpkgs.nixlore.dev>
In-Reply-To: <256638@nixpkgs.nixlore.dev>
References: <256638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256638#issuecomment-1743374400
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am tentatively approving this since all bcachefs tests pass. The cryptsetup tests issue, which IIRC is a util-linux issue, is a blocker however I believe.

If it is the fact that using bcachefs rather than the util-linux patch is the reason for the failing test, than it's not a blocker because it's a different issue and hydra doesn't use bcachefs.
