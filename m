From: "sandikata" <sandikata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirt: openGL does not work with Nvidia GPUs
Date: Thu, 28 Jul 2022 15:50:10 +0000
Message-ID: <164436.c1198334396@nixpkgs.nixlore.dev>
In-Reply-To: <164436@nixpkgs.nixlore.dev>
References: <164436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164436#issuecomment-1198334396
X-GitHub-Login: sandikata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Your only chance is with AMD card not nvidia
> 
> I've got it working actually. I was just hoping for a bit more power for the VM. I know there's a way to uncouple my GPU from Linux and give it to the VM, but that's a pain and I don't want to bother. It's actually working just fine as is, and does what I need it to do for work. I was just looking to see if I could improve it
> 
> And no, I can't replace the GPU, or at least not easily. I have a laptop, not a desktop because I need portability for my job

you don't have power because it doesn't have accelerated graphics inside VM
