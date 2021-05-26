From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechatScripts.wee-slack: 2.7.0 -> 2.8.0
Date: Wed, 26 May 2021 16:51:44 +0000
Message-ID: <124446.c848942437@nixpkgs.nixlore.dev>
In-Reply-To: <124446@nixpkgs.nixlore.dev>
References: <124446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124446#issuecomment-848942437
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have successfully tested loading the script by `nix-shell -p '(weechat.override { configure = {...}: { scripts = [ weechatScripts.wee-slack ]; };})'` instead of deploying it on my server this time :^)
