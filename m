From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verible: init at 0.0-2172-g238b6df6
Date: Fri, 12 Aug 2022 15:38:08 +0000
Message-ID: <186224.c1213245536@nixpkgs.nixlore.dev>
In-Reply-To: <186224@nixpkgs.nixlore.dev>
References: <186224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186224#issuecomment-1213245536
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting that the hash is different on x86 Darwin vs. Linux.
Short of getting a Darwin machine, what are my options to debug this, ideally running on a farm _before_ even creating a pull request ?

In my update I have now limited the platforms to Linux: https://github.com/NixOS/nixpkgs/pull/186224/commits/2c070485a4b2c5edf4abbf589beaf46846b70c1d

... but I'll try @aherrmann 's suggestion to choose the hash depending on the platform.
