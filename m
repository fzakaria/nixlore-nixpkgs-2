From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: help packaging cisco packet-tracer computer networking tool:
Date: Fri, 11 Sep 2020 05:04:48 +0000
Message-ID: <97635.c690875581@nixpkgs.nixlore.dev>
In-Reply-To: <97635@nixpkgs.nixlore.dev>
References: <97635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97635#issuecomment-690875581
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just playing with it today, this gets version 7.3.1 running.
https://gist.github.com/buckley310/b4e718e71fb1c7403fb4ceb8fabbc1c4
`nix-shell -p 'callPackage ./packet_tracer.nix {}' --run packettracer`
