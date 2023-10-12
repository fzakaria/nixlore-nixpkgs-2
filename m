From: "aschleck" <aschleck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia: fabricmanager shouldn't conflict with persistenced
Date: Thu, 12 Oct 2023 07:16:11 +0000
Message-ID: <259887.c1759063689@nixpkgs.nixlore.dev>
In-Reply-To: <259887@nixpkgs.nixlore.dev>
References: <259887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259887#issuecomment-1759063689
X-GitHub-Login: aschleck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started having nvidia-device-plugin failures in my Kubernetes cluster due to this error: https://github.com/NVIDIA/nvidia-docker/issues/1657 . I followed Nvidia's advice and enabled persistenced by hacking around this nixpkgs restriction and now it works great.
