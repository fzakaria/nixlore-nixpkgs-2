From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia_x11_beta: 450.66 -> 440.66.14
Date: Fri, 11 Sep 2020 07:37:46 +0000
Message-ID: <96057.c690930955@nixpkgs.nixlore.dev>
In-Reply-To: <96057@nixpkgs.nixlore.dev>
References: <96057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96057#issuecomment-690930955
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I may have made a mistake in using 450.51 as this wasn't a beta driver (not sure how I got that confused), thanks for catching that, @eadwu 

I've bumped my branch to 450.56.11. This version does contain extensions which 450.57 doesn't. 

One significant wart is that there aren't releases of nvidia-persistenced and nvidia-settings for the beta releases (issues raised: https://github.com/NVIDIA/nvidia-persistenced/issues/8 https://github.com/NVIDIA/nvidia-settings/issues/52) so I've had to add some functionality to use a different version of these than the driver; this is certainly not a configuration supported by Nvidia. However it seems to be working for me using a close but not exact version for these tools :/
