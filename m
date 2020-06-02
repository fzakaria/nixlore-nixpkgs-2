From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nslcd: pull in network-online.target
Date: Tue, 02 Jun 2020 15:55:57 +0000
Message-ID: <89323.c637643733@nixpkgs.nixlore.dev>
In-Reply-To: <89323@nixpkgs.nixlore.dev>
References: <89323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89323#issuecomment-637643733
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We discussed on IRC that it might be better to test if `users.ldap.bind.policy = "hard_init";` might not solve network issues in a more general way.
