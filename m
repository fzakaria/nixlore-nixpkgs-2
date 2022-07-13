From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/61] go,goBuildModules: bump default go version to 1.18
Date: Wed, 13 Jul 2022 12:25:37 +0000
Message-ID: <179622.c1183158001@nixpkgs.nixlore.dev>
In-Reply-To: <179622@nixpkgs.nixlore.dev>
References: <179622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179622#issuecomment-1183158001
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The vendoring falls apart when doing `--rebuild` because upstreams go.mod needs changes. Pinning those packages to 1.17 now.

As it isn't obvious why these are pinned adding comments to the overrides would be good.
