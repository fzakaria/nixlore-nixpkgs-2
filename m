From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] home-assistant: pythonPackages.zigpy-znp: init at 0.2.2; pythonPackages.zigpy: 0.22.2 -> 0.26.0; pythonPackages.zigpy-cc: 0.5.1 -> 0.5.2; pythonPackages.zigpy-xbee: 0.12.1 -> 0.13.0; pythonPackages.zigpy-zigate: 0.6.1 -> 0.6.2
Date: Tue, 27 Oct 2020 00:59:42 +0000
Message-ID: <101557.c716909257@nixpkgs.nixlore.dev>
In-Reply-To: <101557@nixpkgs.nixlore.dev>
References: <101557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101557#issuecomment-716909257
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Oct 26, 2020 at 04:52:12PM -0700, Matt Votava wrote:
> It appears the tests are broken for python 3.7.8, possibly due to https://github.com/Martiusweb/asynctest/issues/152. Should I set doCheck false for python 3.7.8?
> 

As these packages are exclusively used in home-assistant and that runs
on python 3.8, go ahead and disable them for 3.7.

> -- 
> You are receiving this because you were mentioned.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/101557#issuecomment-716888033
