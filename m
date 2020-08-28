From: "dakling" <dakling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Paraview crashes on startup
Date: Fri, 28 Aug 2020 06:41:28 +0000
Message-ID: <96458.c682357155@nixpkgs.nixlore.dev>
In-Reply-To: <96458@nixpkgs.nixlore.dev>
References: <96458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96458#issuecomment-682357155
X-GitHub-Login: dakling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: it now works with [nixGL](https://github.com/guibou/nixGL) (I had tried that yesterday, and it didn't work, but now it does, perhaps because I rebooted in the meantime). Thanks for your support, your work on this package is much appreciated!

Steps that fixed the issue for me in case others encounter similar problems:
1. Follow the installation instructions on  [nixGL](https://github.com/guibou/nixGL) for my graphics driver (intel)
2. reboot (?)
3. run `nixGLIntel paraview`
