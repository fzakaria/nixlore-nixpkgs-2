From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/makeDesktopItem: make overridable
Date: Sat, 16 Jul 2022 18:36:52 +0000
Message-ID: <177039.c1186261680@nixpkgs.nixlore.dev>
In-Reply-To: <177039@nixpkgs.nixlore.dev>
References: <177039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177039#issuecomment-1186261680
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> subtle semantic differences

As far as I can tell, `callPackage` is "done" after it's been invoked with its two arguments. In this case the result of that is a function with a `.override` that we don't use.
Maybe there's something I'm not seeing, but I'm sure the difference would be subtle as you suggest, so I see no reason to delay.
