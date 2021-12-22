From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recent dhcpcd update breaks dhcpcd if Graphene's hardened_malloc is used
Date: Wed, 22 Dec 2021 17:48:16 +0000
Message-ID: <151696.c999758135@nixpkgs.nixlore.dev>
In-Reply-To: <151696@nixpkgs.nixlore.dev>
References: <151696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151696#issuecomment-999758135
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jemalloc and mimalloc also break with privsep enabled. with privsep turned off all allocators work.
