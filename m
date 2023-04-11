From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia drivers with linuxPackages_latest
Date: Tue, 11 Apr 2023 11:17:13 +0000
Message-ID: <221035.c1503144842@nixpkgs.nixlore.dev>
In-Reply-To: <221035@nixpkgs.nixlore.dev>
References: <221035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221035#issuecomment-1503144842
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Ideally the nvidia driver would be backported just like the latest kernels are
> 
> What about backporting the patch instead?

nvidia publishes kernel compatibility updates mixed in with their own updates, so unless a patch for an unsupported kernel cleanly applies to the newer driver it would require additional work to create this patch in the first place.
