From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Thu, 11 Feb 2021 23:34:46 +0000
Message-ID: <112477.c777866583@nixpkgs.nixlore.dev>
In-Reply-To: <112477@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#issuecomment-777866583
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@minijackson On the mix release comment, unless I misunderstand something, this is using mix releases to pack your application.

After @cw789 's comment, here is what I am thinking about.

- ask user to `mix release.init` and add the `RELEASE_TMP="/private/tmp"`
I feel a bit weird having to define the tmp directory before creating a service, but I don't see any way around it at the moment.
