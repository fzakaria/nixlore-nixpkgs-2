From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Thu, 28 Apr 2022 16:32:09 +0000
Message-ID: <161788.c1112416964@nixpkgs.nixlore.dev>
In-Reply-To: <161788@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#issuecomment-1112416964
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>If you remove vim, will it be another way of editing this file?

There is `nano` and i think it's a better choice for people who don't know which editor to choose. Everyone else will install their favorite editor which might be `vim`, but i don't think we have to install it by default. I'm fine with `vim` being there commented out as it's a popular choice.

>but leave firefox so that users can browse the web

we have to leave it until all desktop options have a browser installed by default. i think we can do that later/when time permits. not critical for release
