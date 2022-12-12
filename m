From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcd: add package option
Date: Mon, 12 Dec 2022 20:08:04 +0000
Message-ID: <205827.c1347233242@nixpkgs.nixlore.dev>
In-Reply-To: <205827@nixpkgs.nixlore.dev>
References: <205827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205827#issuecomment-1347233242
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, in my case it's useful. 

I'm still concerned that this will cause problems for other people:

> https://github.com/NixOS/nixpkgs/pull/202611#issuecomment-1326132739
> it may actually be confusing for users at it implies that other versions could be used.

Why do you need this to be a module option? Why can't you override `pkgs.etcd`?
