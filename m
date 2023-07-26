From: "DDoSolitary" <DDoSolitary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: remove PrivateTmp for netdata-ipc
Date: Wed, 26 Jul 2023 15:33:57 +0000
Message-ID: <245538.c1652059104@nixpkgs.nixlore.dev>
In-Reply-To: <245538@nixpkgs.nixlore.dev>
References: <245538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245538#issuecomment-1652059104
X-GitHub-Login: DDoSolitary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius I just checked netdata's source code and it seems that they recently added a new env var allowing custom socket path. It should be available in the latest release (1.41.0). Though I can't find any documentation except the pull request that adds this: https://github.com/netdata/netdata/pull/15215
