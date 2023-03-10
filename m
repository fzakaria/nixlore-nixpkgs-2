From: "sg-qwt" <sg-qwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-fhs-userenv-bubblewrap: Preserve symlinks in /etc
Date: Fri, 10 Mar 2023 16:49:24 +0000
Message-ID: <183874.c1464085730@nixpkgs.nixlore.dev>
In-Reply-To: <183874@nixpkgs.nixlore.dev>
References: <183874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183874#issuecomment-1464085730
X-GitHub-Login: sg-qwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe so. It'd also solve many other trick issues caused by missing symlink in sandbox (eg, wrong timezone in steam client)
