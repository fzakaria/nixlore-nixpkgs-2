From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document NixOS module inputs
Date: Mon, 02 Aug 2021 20:17:08 +0000
Message-ID: <132419.c891304801@nixpkgs.nixlore.dev>
In-Reply-To: <132419@nixpkgs.nixlore.dev>
References: <132419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132419#issuecomment-891304801
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's not NixOS-specific; only pioneered with it. (I know you know; typo?)

Oh yeah, should be "module system" as you suggest instead :)

> Should we encourage this though? It's a flat namespace and it's not as powerful as options, iirc. So why not put your stuff in the `config` namespace?

I agree that in general it should be discouraged. Though defining options currently has the problem that the type that is being used can influence evaluation of the value. However, it just so happens that I worked on improving this today, see https://github.com/NixOS/nixpkgs/pull/132448
