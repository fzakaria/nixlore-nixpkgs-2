From: "droidmonkey" <droidmonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keepassxc: 2.6.6 -> 2.7.1
Date: Fri, 22 Apr 2022 10:04:43 +0000
Message-ID: <166010.c1106323658@nixpkgs.nixlore.dev>
In-Reply-To: <166010@nixpkgs.nixlore.dev>
References: <166010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166010#issuecomment-1106323658
X-GitHub-Login: droidmonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For your pcsc errors you might need to adjust this to account for nixos: https://github.com/keepassxreboot/keepassxc/blob/f15ee904298d62ef5bda0cd8eda9ace45d7288ff/src/keys/drivers/YubiKeyInterfacePCSC.cpp#L34
