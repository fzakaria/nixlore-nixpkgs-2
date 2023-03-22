From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform-providers.scalr: init at 1.0.4
Date: Wed, 22 Mar 2023 03:39:52 +0000
Message-ID: <222376.c1478877593@nixpkgs.nixlore.dev>
In-Reply-To: <222376@nixpkgs.nixlore.dev>
References: <222376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222376#issuecomment-1478877593
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What if we could somehow keep all the conditional logic for github packages separate and keep the existing logic intact, perhaps with some sort of wrapper that called common functions but overrode the few things that are special to github repo packages?

My point of view is that adding providers that don't use the official registry is basically just doubling the complexity of the packaging and scripts, regardless of how simple it may be.
