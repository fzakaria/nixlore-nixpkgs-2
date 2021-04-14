From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-azure-login: init at 3.3.0
Date: Wed, 14 Apr 2021 13:47:04 +0000
Message-ID: <110634.c819531518@nixpkgs.nixlore.dev>
In-Reply-To: <110634@nixpkgs.nixlore.dev>
References: <110634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110634#issuecomment-819531518
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > was netlify-cli already broken, by chance? This seems more trouble than it's worth at this point.
> 
> yeah, since a bit longer.

Great, thanks! I think this is ready for review then. It would be nice if someone could test on Darwin. For now, I've just done `meta.platforms = pkgs.lib.platforms.linux`.
