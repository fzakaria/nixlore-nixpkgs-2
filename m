From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] x11: Source startup files for various shells
Date: Wed, 24 Aug 2022 21:04:56 +0000
Message-ID: <187620.c1226344201@nixpkgs.nixlore.dev>
In-Reply-To: <187620@nixpkgs.nixlore.dev>
References: <187620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187620#issuecomment-1226344201
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I only managed to make something for SDDM that generates tests for bash dot profile files (`.profile`, `.bash_login`, `.bash_profile`). Generating tests per display manager is a whole other beast as first I'd have to understand how each works. So, for now is just `sddm` + `bash` and its files. I hope it's sufficient. 

As a nix noob, I'm not versed enough in the nix language to understand what's going on with `build-vm` and how to pass variables to the VM's config in order to programmatically set the default shell for user. Especially without a debugger to step through the code, I'm pretty lost. Personally, bash is king, so if someone who knows or understands more about the test setup to generate the missing tests, that would be great.
