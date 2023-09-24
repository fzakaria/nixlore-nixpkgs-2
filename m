From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/device-tree: Add more options to the module
Date: Sun, 24 Sep 2023 17:28:38 +0000
Message-ID: <251898.r1641093197@nixpkgs.nixlore.dev>
In-Reply-To: <251898@nixpkgs.nixlore.dev>
References: <251898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251898#pullrequestreview-1641093197
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there are two ways you could proceed with this PR:

1. The changes in the first four commits (through 88f30435e16aac1a542baf6c98396da292038dc7) look good to me. You should just squash them down to 1-2 commits to make it ready to merge. Then, you could return to the `dtsSource` changes in a second PR.

2. You could keep going with the `dtsSource` changes, making the options more composable as discussed in my other comments.

I encourage you to go with option (1) so that it's easier to merge this change ahead of 23.11. If you do, feel free to ping me on a second PR for a review.
