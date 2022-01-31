From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opentelemetry-collector: 0.40.0 -> 0.43.1, opentelemetry-collector-contrib: init at 0.43.0
Date: Mon, 31 Jan 2022 08:48:12 +0000
Message-ID: <157001.c1025502795@nixpkgs.nixlore.dev>
In-Reply-To: <157001@nixpkgs.nixlore.dev>
References: <157001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157001#issuecomment-1025502795
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah for upstream the goal is to make the binary portable to any system. Within nixpkgs we have more control of whether or not someone has available the dynamic libraries we link to.

It seems to be preferred to lean towards linking rather than static binaries in nixpkgs. It's easy enough for someone to add an overlay to build it statically, or if enough users request it change back in issues/matrix we can always switch it back at that point
