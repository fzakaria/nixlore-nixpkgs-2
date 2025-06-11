From: "Andonvr" <Andonvr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [package request]: NordVPN
Date: Wed, 11 Jun 2025 13:27:02 +0000
Message-ID: <101864.c2962711585@nixpkgs.nixlore.dev>
In-Reply-To: <101864@nixpkgs.nixlore.dev>
References: <101864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101864#issuecomment-2962711585
X-GitHub-Login: Andonvr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The gist worked wonders for me!  At first.
Due to Vodafone (boooohhh!), I had to use obfuscated servers (set technology to "openvpn" and obfuscate to "true).
At some point, for some reason, that stopped working. Looking at the logs, I saw NordVPN required `chattr`.

So: Add `e2fsprogs` to the `targetPkgs` and `callPackage` lists.
Then the gist worked again.
