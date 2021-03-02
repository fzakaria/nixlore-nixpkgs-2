From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Tue, 02 Mar 2021 03:19:45 +0000
Message-ID: <112477.c788548407@nixpkgs.nixlore.dev>
In-Reply-To: <112477@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#issuecomment-788548407
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mkg20001 do you know in which step this is happening?
Is this on `mix deps.get`? Maybe it's just a matter of passing a flag to it? https://hexdocs.pm/mix/Mix.Tasks.Deps.Get.html#content
For example --no-archives-check ?
Is this on `mix deps.compile`?
Here is the list of flags
https://hexdocs.pm/mix/Mix.Tasks.Compile.html
perhaps we also have to do the archives check here?
