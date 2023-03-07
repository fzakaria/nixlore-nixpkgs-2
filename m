From: "katanallama" <katanallama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia: Add Reverse Prime Sync
Date: Tue, 07 Mar 2023 11:51:28 +0000
Message-ID: <165188.c1458032508@nixpkgs.nixlore.dev>
In-Reply-To: <165188@nixpkgs.nixlore.dev>
References: <165188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165188#issuecomment-1458032508
X-GitHub-Login: katanallama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Managed to get this working, it's far from reliable, but it works for my needs for the time being as I suspect my hardware is playing a part in my issue. 

I can change the layout of both external monitors, but only if I position them in a certain way, otherwise X crashes. For instance, I can set my secondary monitor to the right of primary, but not to the left of primary. 

I have to log in with the monitor that is connected to the iGPU unplugged with the primary plugged into the GPU, otherwise X crashes immediately on login. 

I will keep playing around with it and post my Xorg.0.log later.
