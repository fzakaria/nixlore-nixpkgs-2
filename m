From: "yuuyins" <yuuyins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] davinci-resolve: 17.4.3 -> 18.1.4
Date: Sat, 01 Jul 2023 00:08:29 +0000
Message-ID: <240549.c1615290387@nixpkgs.nixlore.dev>
In-Reply-To: <240549@nixpkgs.nixlore.dev>
References: <240549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240549#issuecomment-1615290387
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidak with nvidia offload, tested with nvidia cuda

![davinci-resolve-preferences-memory-and-gpu-nvidia-cuda](https://github.com/NixOS/nixpkgs/assets/86538850/dce175bf-914c-455b-83bf-e25c00e956af)

![davinci-resolve-18 1 4-linux-nvidia-cuda-render](https://github.com/NixOS/nixpkgs/assets/86538850/ecb07ebb-4f74-44a3-a435-236c7f10c400)

tested:
- Create a new project
- Load existing projects
- Playback project timeline
- Cut video
- Apply color correction
- Apply effects
- Fusion
- Color
- Fairlight
- Render projects
