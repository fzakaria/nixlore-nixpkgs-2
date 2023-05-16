From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libedgetpu: package and provide nixos module
Date: Tue, 16 May 2023 11:24:17 +0000
Message-ID: <188719.c1549477959@nixpkgs.nixlore.dev>
In-Reply-To: <188719@nixpkgs.nixlore.dev>
References: <188719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188719#issuecomment-1549477959
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are lots of people with Corals (for frigate) and there are no indications that Google will stop making them, just supply issues.

Frigate 0.12.0 does support Intel GNA via openvino. But I would surely be interested in someone packaging [libedgetpu](https://github.com/google-coral/libedgetpu) and [pycoral](https://github.com/google-coral/pycoral), so we can support that as well. @cpcloud offered to check up on them, but have yet to hear back from him.

The frigate PR at #214428 has been coming along nicely, and we're finishing up the tests currently.
