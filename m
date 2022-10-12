From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Udev keyboard remapping: ExtraHwdb does not work anymore?
Date: Wed, 12 Oct 2022 08:29:12 +0000
Message-ID: <182966.c1275787348@nixpkgs.nixlore.dev>
In-Reply-To: <182966@nixpkgs.nixlore.dev>
References: <182966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182966#issuecomment-1275787348
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whoo amazing! So it explains why the test fails now, the commit that introduces that is quite recent https://github.com/NixOS/nixpkgs/commit/56109be38bb159fe5dcb0dc7d8878577c69c9389 (I was actually bisecting to it but because of the fact that hydra does not build all commits it takes quite a long time to bisect it…)

Now I need to figure out why in my case it fails… I guess I will need to debug further my `extraHwdb` file ^^ (I find udev-stuff to be really hard to debug… finding the name of a device should not be that hard!)
