From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-ethereum: 1.10.21 -> 1.10.22
Date: Wed, 24 Aug 2022 12:18:17 +0000
Message-ID: <187981.c1225644193@nixpkgs.nixlore.dev>
In-Reply-To: <187981@nixpkgs.nixlore.dev>
References: <187981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187981#issuecomment-1225644193
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do NOT merge this. This release contains a bug which corrupts already synced state, see the release notes:

>WARNING: This release seems to contain a regression that can corrupt the local state. Please hold on with updating while we investigate the issue!

https://github.com/ethereum/go-ethereum/releases/tag/v1.10.22

Instead we should upgrade straight to [`1.10.23`](https://github.com/ethereum/go-ethereum/releases/tag/v1.10.22) which fixes that bug.

>Geth v1.10.23 is a hotfix release for a pruning regression that was introduced in v1.10.22. For technical details on the bug, please check out the [PR that fixes it](https://github.com/ethereum/go-ethereum/pull/25581).

https://github.com/ethereum/go-ethereum/releases/tag/v1.10.23
