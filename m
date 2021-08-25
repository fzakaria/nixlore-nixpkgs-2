From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writers: drop writeC
Date: Wed, 25 Aug 2021 20:06:49 +0000
Message-ID: <135642.c905836909@nixpkgs.nixlore.dev>
In-Reply-To: <135642@nixpkgs.nixlore.dev>
References: <135642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135642#issuecomment-905836909
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think in the current form it would make it harder to re-implement `writeC` with better interface due to more potential users. And the other function can be also used with `builtins.readFile` to allow files as argument.
