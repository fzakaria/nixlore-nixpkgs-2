From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] home-assistant: 2021.6.6 -> 2021.7.0
Date: Thu, 22 Jul 2021 22:29:13 +0000
Message-ID: <129644.c885276865@nixpkgs.nixlore.dev>
In-Reply-To: <129644@nixpkgs.nixlore.dev>
References: <129644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129644#issuecomment-885276865
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disabled tests for ssdp, upnp, zeroconf and sonos. They all try to join multicast groups in the build sandbox, but fail to find a proper interface to do so.

That was a mess. Still no clue how and why that happens now.
