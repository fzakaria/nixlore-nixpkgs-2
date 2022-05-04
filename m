From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/openssh: add timeouts to all ssh invocations
Date: Wed, 04 May 2022 05:02:11 +0000
Message-ID: <171488.c1116931152@nixpkgs.nixlore.dev>
In-Reply-To: <171488@nixpkgs.nixlore.dev>
References: <171488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171488#issuecomment-1116931152
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 30 second timeouts are _extremely_ generous and largely chosen by measuring how long the entire test takes to run on my (fast) machine.
