From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 21.2.5 -> 21.2.6
Date: Fri, 26 Nov 2021 20:45:08 +0000
Message-ID: <147421.c980429239@nixpkgs.nixlore.dev>
In-Reply-To: <147421@nixpkgs.nixlore.dev>
References: <147421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147421#issuecomment-980429239
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I hope it's fine for `staging-next` then.

I'm pretty confused why there are more rebuilds on Darwin than on Linux (not sure if we discussed that before but that could be something for @NixOS/darwin-maintainers to investigate). I'm not familiar with Darwin but IIRC/AFAIK the OpenGL libraries from Apple are used there, so I'm not sure why so many Darwin packages even depend on Mesa (since the GL headers should be used from libglvnd now).

Maybe we lack the changes from https://github.com/NixOS/nixpkgs/pull/118479 for Darwin?
