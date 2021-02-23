From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/plymouth: use bgrt theme
Date: Tue, 23 Feb 2021 12:05:24 +0000
Message-ID: <114000.c784153690@nixpkgs.nixlore.dev>
In-Reply-To: <114000@nixpkgs.nixlore.dev>
References: <114000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114000#issuecomment-784153690
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AMD GPU
> 
> https://youtu.be/88boyDEVKDs
> 
> I still see stage1 console output.

We still see stage-1 because plymouth can't start that early because we don't have https://github.com/NixOS/nixpkgs/pull/74842#issue-347785052

But yeah, I didn't even see the splash in your video. According to https://hansdegoede.livejournal.com/20632.html
>  The graphics drivers for AMD and Nvidia GPUs reset the hardware when loading, this will cause the display to temporarily go black. There is nothing which can be done about this.

So it will not be perfect for these users, but u should see it. Do you boot in UEFI mode?
