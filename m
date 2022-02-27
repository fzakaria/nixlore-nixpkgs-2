From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hardened NixOS profile renders external mouse and keyboard unusable
Date: Sun, 27 Feb 2022 17:25:53 +0000
Message-ID: <161964.c1053622482@nixpkgs.nixlore.dev>
In-Reply-To: <161964@nixpkgs.nixlore.dev>
References: <161964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161964#issuecomment-1053622482
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what the hardened NixOS profile is supposed to accomplish

I admit I have not thoroughly investigated what are the implied effects of the various options are, i.e. whether security.lockKernelModules prevents external input devices from functioning.

But as input devices are fundamental in interacting with computers, it is IMHO at least necessary to warn users of this potential loss of functionality.
