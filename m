From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox module: unable to pass third-party native messaging hosts
Date: Fri, 21 Apr 2023 03:39:40 +0000
Message-ID: <227303.c1517214130@nixpkgs.nixlore.dev>
In-Reply-To: <227303@nixpkgs.nixlore.dev>
References: <227303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227303#issuecomment-1517214130
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I'm packaging a new thing, how do I add it to Firefox via nixpkgs.config.firefox without passing a custom nixpkgs?

I thought you can't do that and it's not related to nixos/firefox. You have to override firefox to add a package to extraNativeMessagingHosts. Currently the problem is that nixos/firefox also override firefox to add packages to extraNativeMessagingHosts.
