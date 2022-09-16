From: "aou" <aou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia: Add Reverse Prime Sync
Date: Fri, 16 Sep 2022 20:38:15 +0000
Message-ID: <165188.c1249790242@nixpkgs.nixlore.dev>
In-Reply-To: <165188@nixpkgs.nixlore.dev>
References: <165188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165188#issuecomment-1249790242
X-GitHub-Login: aou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GoogleBot42 Is there a difference then, between reverse prime and what I'm doing with 
```
xrandr --setprovideroutputsource NVIDIA-G0 modesetting && \
xrandr --auto && \
xrandr --fb 4480x1440 --output eDP-1 --mode 1920x1200 --pos 2560x0
```
? Performance with what I'm currently doing is not great, I think because the iGPU is driving the entire framebuffer / both screens, is there a performance benefit to reverse_prime over offloading?
