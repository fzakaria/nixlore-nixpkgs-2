From: "alexjp" <alexjp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: brave: gpu rasterization and hardware acceleration broken
Date: Wed, 04 May 2022 13:06:55 +0000
Message-ID: <137232.c1117291155@nixpkgs.nixlore.dev>
In-Reply-To: <137232@nixpkgs.nixlore.dev>
References: <137232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137232#issuecomment-1117291155
X-GitHub-Login: alexjp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jaen  I am using wayland, I think on x11 I also get gpu accel. But on wayland, it only works with that change.

On wayland, this is what happens with that change:

with lib change:

![with_libGL](https://user-images.githubusercontent.com/85806/166686936-c7c85524-0a07-4ca6-bb5a-bf01d65c8d6f.png)


without it (as it is on nixos-unstable ):

![without_libGL](https://user-images.githubusercontent.com/85806/166687004-7e607023-b648-492d-87da-8140b41d12dd.png)
