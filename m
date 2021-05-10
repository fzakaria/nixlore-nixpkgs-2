From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.hid-nintendo: init at 3.1
Date: Mon, 10 May 2021 16:00:57 +0000
Message-ID: <108348.c836884504@nixpkgs.nixlore.dev>
In-Reply-To: <108348@nixpkgs.nixlore.dev>
References: <108348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108348#issuecomment-836884504
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that this evaluates and builds (on both `linuxPackages` and `linuxPackages_latest`), and that the module seems to work (I was able to `insmod` it). I haven't tried pairing a controller but I don't see why it shouldn't work.
