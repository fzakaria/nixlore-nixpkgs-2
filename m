From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] soldat-unstable: init at unstable-2020-11-26; gamenetworkingsockets: init at 1.2.0
Date: Mon, 11 Jan 2021 09:44:23 +0000
Message-ID: <108436.c757816219@nixpkgs.nixlore.dev>
In-Reply-To: <108436@nixpkgs.nixlore.dev>
References: <108436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108436#issuecomment-757816219
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, this is a genuine issue with GameNetworkingSockets, `SOCK_NONBLOCK` doesn't exist on darwin. I've marked it as broken for now and will try to get a patch into upstream and the come back to fix the package.
