From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to conditionally install packages for macOS >= 12?
Date: Sat, 22 Oct 2022 15:40:35 +0000
Message-ID: <197237.c1287830457@nixpkgs.nixlore.dev>
In-Reply-To: <197237@nixpkgs.nixlore.dev>
References: <197237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197237#issuecomment-1287830457
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I see is https://github.com/NixOS/nixpkgs/blob/18301ffa892ed4706dba44eccc8cadf31a2195f6/lib/systems/examples.nix#L255-L263 and https://github.com/NixOS/nixpkgs/blob/18301ffa892ed4706dba44eccc8cadf31a2195f6/lib/systems/examples.nix#L281-L285 so you would need to add a custom system with right sdk. Also you might need to assert with `stdenv.hostPlatform.darwinSdkVersion`. What error do you get that require macOs >= 12 ?
