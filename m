From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/bit-representation: init
Date: Mon, 05 Feb 2024 16:06:44 +0000
Message-ID: <258834.c1927338824@nixpkgs.nixlore.dev>
In-Reply-To: <258834@nixpkgs.nixlore.dev>
References: <258834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258834#issuecomment-1927338824
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But I guess much more importantly, can you show why we need all of these? We shouldn't add functions without use cases to lib.

When working with ip addresses and subnets having functions to convert to and from binary and hex to decimal is incredibly useful. Like writing a function to check if a ip is part of a subnet basically requires converting it and it's netmask to binary and throwing and logic on it, or when doing any calculations with ipv6 where the entire ip is represented as hex values.
