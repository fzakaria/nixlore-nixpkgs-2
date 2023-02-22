From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_6_2.nvidia_x11: disable ibt
Date: Wed, 22 Feb 2023 17:29:18 +0000
Message-ID: <217718.c1440472206@nixpkgs.nixlore.dev>
In-Reply-To: <217718@nixpkgs.nixlore.dev>
References: <217718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217718#issuecomment-1440472206
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`objtool` is very unhappy and has added a lot of warnings to the build, but I don't believe it is possible to suppress them. So we will need to live with them until nvidia fixes their compiler.

At least it will be easy to see when nvidia adds IBT support, since it will remove all those warnings.
