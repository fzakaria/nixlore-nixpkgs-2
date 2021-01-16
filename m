From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steam-fhsenv: don't unshare pid
Date: Sat, 16 Jan 2021 22:03:42 +0000
Message-ID: <109466.c761686682@nixpkgs.nixlore.dev>
In-Reply-To: <109466@nixpkgs.nixlore.dev>
References: <109466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109466#issuecomment-761686682
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot, I can confirm it works. By the way, if you have any idea on how to make bubblewrap run packages that require fuse internally, I would be very happy to hear about it. This is used for example by some AppImages like LittleWeeb (and since `appimage-run` segfault on that image, I would have love to see if steam-run could get anything better). But anyway, I guess it's a different topic, this PR can be merged independently. Thanks again.
