From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt_5_9_0: mark as insecure
Date: Sat, 30 Jan 2021 16:42:16 +0000
Message-ID: <111322.c770241547@nixpkgs.nixlore.dev>
In-Reply-To: <111322@nixpkgs.nixlore.dev>
References: <111322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111322#issuecomment-770241547
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It should already be unbuiltable in nixpkgs because cryptography is marked as insecure.

`python2.pkgs.cryptography` builds just fine since cbe4b091b862a581fff6ce9797c1a8a7ef8b32e3
