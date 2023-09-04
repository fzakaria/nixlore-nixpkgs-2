From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nftables: extend check redirects
Date: Mon, 04 Sep 2023 18:28:21 +0000
Message-ID: <238846.c1705603906@nixpkgs.nixlore.dev>
In-Reply-To: <238846@nixpkgs.nixlore.dev>
References: <238846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238846#issuecomment-1705603906
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if i understand it compared to https://github.com/NixOS/nixpkgs/pull/241680 this allows users to reference paths from the current machine. this doesn't really make sense to me as this build might be building the configuration for another machine that has nothing to do with this one.

when would we want this?
