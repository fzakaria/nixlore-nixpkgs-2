From: "mattmelling" <mattmelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esptool: 3.1 -> 3.2
Date: Wed, 27 Oct 2021 11:55:23 +0000
Message-ID: <143094.c952846813@nixpkgs.nixlore.dev>
In-Reply-To: <143094@nixpkgs.nixlore.dev>
References: <143094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143094#issuecomment-952846813
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested this morning and all the binaries worked; was able to read a chip ID with esptool. The other binaries run however I don't have a device supported by either espefuse or espsecure (they are both able to contact the device but reject it due to the model number).
