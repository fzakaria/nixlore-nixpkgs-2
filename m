From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sdImage: add postBuildCommands
Date: Thu, 27 Aug 2020 18:16:03 +0000
Message-ID: <96460.c682111235@nixpkgs.nixlore.dev>
In-Reply-To: <96460@nixpkgs.nixlore.dev>
References: <96460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96460#issuecomment-682111235
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks eval for me:
~~~
The option `sdImage.postBuildCommands' is used but not defined.
~~~
