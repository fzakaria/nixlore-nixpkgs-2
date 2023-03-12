From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc_multi: fix invalid 32bit glibc when cross compiling
Date: Sun, 12 Mar 2023 15:21:01 +0000
Message-ID: <220192.c1465226384@nixpkgs.nixlore.dev>
In-Reply-To: <220192@nixpkgs.nixlore.dev>
References: <220192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220192#issuecomment-1465226384
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that does not look correct. If I build the normal glibc_multi then I'm mixing a build glibc32 with a host glibc64.
