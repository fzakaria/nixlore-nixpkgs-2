From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tor: fixes for settings.HidServAuth
Date: Mon, 10 May 2021 13:07:02 +0000
Message-ID: <122439.c836677107@nixpkgs.nixlore.dev>
In-Reply-To: <122439@nixpkgs.nixlore.dev>
References: <122439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122439#issuecomment-836677107
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we add a test case to nixos/tests/tor.nix?

I just tried this for 30 min, and it's surprisingly fiddly to test a hidden services. It requires setting up a directory authority, a relay, a server, a client, and coordinating various keys in various formats between the different actors.
