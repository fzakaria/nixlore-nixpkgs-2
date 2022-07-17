From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: don't `doInstallCheck` on darwin by default
Date: Sun, 17 Jul 2022 01:04:33 +0000
Message-ID: <181744.c1186360047@nixpkgs.nixlore.dev>
In-Reply-To: <181744@nixpkgs.nixlore.dev>
References: <181744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181744#issuecomment-1186360047
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's preferable that it be slow to build than silently broken?

Is everything slow, or are there a couple very slow tests you can mask instead?
