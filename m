From: "FedX-sudo" <FedX-sudo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickemu: 4.0 -> 4.3
Date: Sun, 18 Sep 2022 15:47:36 +0000
Message-ID: <191747.c1250334977@nixpkgs.nixlore.dev>
In-Reply-To: <191747@nixpkgs.nixlore.dev>
References: <191747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191747#issuecomment-1250334977
X-GitHub-Login: FedX-sudo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. On my system I have passed-though OVMF Full in an override, and have been unable to get Windows11 to boot. 

Can you provide more info on the other changes? I see no references to socat in the Quickemu docs, and is using `sed` more effective then `wrapprogram` in any way? 

However, I do belive moving to OVMFFull is probably the correct move as I have had many people inqure about Windows support, and the go-to answer is OVMFFull...
