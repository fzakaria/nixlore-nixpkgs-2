From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] libglvnd: use meson and fix static build
Date: Fri, 25 Mar 2022 16:41:13 +0000
Message-ID: <165452.c1079205726@nixpkgs.nixlore.dev>
In-Reply-To: <165452@nixpkgs.nixlore.dev>
References: <165452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165452#issuecomment-1079205726
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```sh
git rebase --onto=upstream/master libglvnd-static~1 libglvnd-static
``` 
should help, and then it will be ready for a new PR.

Just replace `upstream` with the name of the remote branch pointing to https://github.com/NixOS/nixpkgs.
