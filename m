From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs-unstable: 2.0.4 -> 2.1.0-rc1
Date: Sun, 18 Apr 2021 12:21:09 +0000
Message-ID: <118616.c821983150@nixpkgs.nixlore.dev>
In-Reply-To: <118616@nixpkgs.nixlore.dev>
References: <118616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118616#issuecomment-821983150
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 @jonringer What's your opinion on my previous comment? There are no derivations in nixpkgs that reference `zfs.lib`  (or `zfs.dev` for that matter), so merging `$out` and `$lib` should not be a problem and is a simple fix.
