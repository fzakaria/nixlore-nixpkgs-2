From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veilid: init at 0.1.7
Date: Tue, 15 Aug 2023 19:11:48 +0000
Message-ID: <248581.c1679458579@nixpkgs.nixlore.dev>
In-Reply-To: <248581@nixpkgs.nixlore.dev>
References: <248581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248581#issuecomment-1679458579
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm trying to remove "lib" as a dependency of "out"
> 
> Maybe change the build command from "--workspace" to "-p" "veilid-server" "-p" "veilid-cli"?

That would package lib, I still want it, Just not ship the 550MB with the bins.

The current version looks ok. -lib is still being built and closure size is 62MB
