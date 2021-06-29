From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vault-bin: wrap with gawk glibc
Date: Tue, 29 Jun 2021 00:18:53 +0000
Message-ID: <128516.c870133064@nixpkgs.nixlore.dev>
In-Reply-To: <128516@nixpkgs.nixlore.dev>
References: <128516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128516#issuecomment-870133064
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The call comes from https://github.com/mitchellh/go-homedir/blob/master/homedir.go#L114
> So I guess this is an edge-case that we could work around by setting `HOME` instead.

I would rather have it fixed for most people. Glibc is likely to be on a system regardless, and gawk is pretty small size difference from glibc.
