From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lscolors: 0.8.0 -> 0.8.1
Date: Wed, 17 Nov 2021 02:48:05 +0000
Message-ID: <145958.c971124868@nixpkgs.nixlore.dev>
In-Reply-To: <145958@nixpkgs.nixlore.dev>
References: <145958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145958#issuecomment-971124868
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test tries to create a setuid bit which is probably forbidden in the sandbox

https://github.com/sharkdp/lscolors/blob/master/src/lib.rs#L575-L577
