From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next 2022-03-23
Date: Mon, 04 Apr 2022 07:56:33 +0000
Message-ID: <165406.c1087232711@nixpkgs.nixlore.dev>
In-Reply-To: <165406@nixpkgs.nixlore.dev>
References: <165406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165406#issuecomment-1087232711
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I switched the `staging-small` jobset to this branch to get basic coverage before merging.  Right now the -small channel would get blocked on:
- [x] some missing dependencies in installer tests (quite recurring issue): 
  https://hydra.nixos.org/eval/1753111#tabs-still-fail
