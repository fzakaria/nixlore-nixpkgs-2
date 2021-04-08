From: "bhankas" <bhankas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pmbootstrap: init at 1.30.0
Date: Thu, 08 Apr 2021 17:49:29 +0000
Message-ID: <118444.c816019102@nixpkgs.nixlore.dev>
In-Reply-To: <118444@nixpkgs.nixlore.dev>
References: <118444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118444#issuecomment-816019102
X-GitHub-Login: bhankas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tried building an image with this and booting it (for the pine64 pinephone). That all went fine.
> 
> I did hit an issue with registering the binfmt wrapper, but presumably that's an issue with the tool itself (second time around it didn't want to register for some reason, first time image was built successfully).

Thanks for testing!

I am also facing some weird issues, but so far I have found zapping any artifacts before beginning new build usually works, as does running in the exact dir where the chroot is stored. I cannot say about the root cause itself and I have not tested full matrix of possibilites, but this has worked for me so far.
