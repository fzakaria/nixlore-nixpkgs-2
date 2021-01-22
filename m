From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vmware-horizon-client crashes upon attempting to connect
Date: Fri, 22 Jan 2021 22:56:16 +0000
Message-ID: <109312.c765732085@nixpkgs.nixlore.dev>
In-Reply-To: <109312@nixpkgs.nixlore.dev>
References: <109312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109312#issuecomment-765732085
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well that was easy, I just deleted libjpeg.so from the vmware files :)
I also realized that they released a new version two weeks ago, so I bumped the version.
Give my branch a try now and see if it resolves everything for you. If it does, I'll PR it.
