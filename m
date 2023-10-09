From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ecryptfs
Date: Mon, 09 Oct 2023 23:09:08 +0000
Message-ID: <231554.c1754042284@nixpkgs.nixlore.dev>
In-Reply-To: <231554@nixpkgs.nixlore.dev>
References: <231554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231554#issuecomment-1754042284
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ecryptfs-mount-private-wrapped

@crimeminister Yes, but I fixed it that with PR https://github.com/NixOS/nixpkgs/pull/190944 which was merged last month (requires setting `programs.ecryptfs.enable = true`, added by that PR).
