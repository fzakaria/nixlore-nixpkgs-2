From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recent dhcpcd update breaks dhcpcd if Graphene's hardened_malloc is used
Date: Sun, 30 Jan 2022 17:37:10 +0000
Message-ID: <151696.c1025192101@nixpkgs.nixlore.dev>
In-Reply-To: <151696@nixpkgs.nixlore.dev>
References: <151696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151696#issuecomment-1025192101
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

argh, that test should go into the dhcpcd package test list then. we'd say that dhcpcd opting out shouldn't be done without issuing a warning, but it's certainly an option. or we could compile two versions (`dhcpcd`, `dhcpcdForHardened`?), one with privsep and one without, chosen automatically by the module?
