From: "DAlperin" <DAlperin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jetbrains Gateway client support
Date: Thu, 28 Apr 2022 23:05:53 +0000
Message-ID: <163478.c1112733017@nixpkgs.nixlore.dev>
In-Reply-To: <163478@nixpkgs.nixlore.dev>
References: <163478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163478#issuecomment-1112733017
X-GitHub-Login: DAlperin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Jetbrains has become more serious about pushing their remote developement model, for instance: https://blog.jetbrains.com/blog/2022/04/28/jetbrains_partners_with_gitpod/. It seems Jetbrains is trying to push this as a new standard, whether or not they succeed, I think it is prudent to try and bring it to NixOS.

It's been determined that running the jetbrains gateway app in and of itself is possible as suspected: https://discourse.nixos.org/t/jetbrains-gateway-client-support-on-nixos/18108/2

Unfortunately gateway seems to download and run it's own client instances of the IDEs, not our nix packaged ones. This is where my debugging skills have left me, I am neither familiar enough with jetbrains internals or how NixOS packages it it.

@edwtjo, @gytis-ivaskevicius, and @steinybot, I figured I would ping you to see if you have any ideas, since yall are the maintainers for `jetbrains.idea-ultimate`.
