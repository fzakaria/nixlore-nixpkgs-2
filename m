From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bisq-desktop: BUG: Could not connect to running Tor: Error reply: Invalid key type
Date: Tue, 21 Sep 2021 10:49:36 +0000
Message-ID: <138786.c923862908@nixpkgs.nixlore.dev>
In-Reply-To: <138786@nixpkgs.nixlore.dev>
References: <138786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138786#issuecomment-923862908
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error comes from here: https://github.com/bisq-network/bisq/blob/b6f9231af968811e19b96c3d3137e37499b555d7/p2p/src/main/java/bisq/network/p2p/network/TorNetworkNode.java#L302

Do you have a stacktrace? Also, is your Bisq client already set to use Tor onion v3? The Tor package on Nixpkgs master/unstable doesn't support Tor onion v2.
