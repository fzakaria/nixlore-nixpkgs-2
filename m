From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix.settings.max-jobs defaults to auto which doesn't match nix's default
Date: Thu, 03 Nov 2022 20:33:41 +0000
Message-ID: <198668.c1302633236@nixpkgs.nixlore.dev>
In-Reply-To: <198668@nixpkgs.nixlore.dev>
References: <198668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198668#issuecomment-1302633236
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And max cores defaults to 0, which allows make and ninja to start as many jobs as core available.
A default NixOS allows to start on a 32 core machine 1024 build processes.
The load guard was removed with #192447 .

I highly recommend to set max jobs to 1.
