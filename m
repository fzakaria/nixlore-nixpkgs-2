From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: add `dhcpServerStaticLeaseConfig` option
Date: Wed, 10 Nov 2021 21:30:46 +0000
Message-ID: <145183.c965761208@nixpkgs.nixlore.dev>
In-Reply-To: <145183@nixpkgs.nixlore.dev>
References: <145183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145183#issuecomment-965761208
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re the test failure, it'd be interesting to see the bytes on the wire between `client` and `router`, to see which MAC address is sent. I don't know how to do that. Can a delay be added to startup, during which time you could SSH in? Or perhaps the VM could run tcpdump at early boot?
