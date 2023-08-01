From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Configuration checks during activation phase
Date: Tue, 01 Aug 2023 02:22:34 +0000
Message-ID: <95090.c1659465283@nixpkgs.nixlore.dev>
In-Reply-To: <95090@nixpkgs.nixlore.dev>
References: <95090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95090#issuecomment-1659465283
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not stale. My use case here is checking DHCP daemon config, as the validation only works on the host, so it cannot be done at build time. I lost DHCP on a network recently when the daemon failed to start after NixOS activation—and losing DHCP on a network can put things in a quite unpleasant place.
