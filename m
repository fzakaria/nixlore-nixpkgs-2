From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Sun, 24 Sep 2023 17:58:26 +0000
Message-ID: <216245.c1732631753@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-1732631753
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, sadly with this latest commit my laptop doesn't seem to be able to build opencv anymore. The kernel ends up running out of memory just before the build completes and kills the script before it can finish. Is there any possible way of giving an option to configure the build process of opencv or any other possible way of building the package without it crashing the system?

-- Edit --
I just got an idea, since Howdy also can use ffmpeg, maybe have another version of howdy that builds with ffmpeg instead of opencv? That way I and others can just simply switch between the package versions by telling the config which howdy package to use
