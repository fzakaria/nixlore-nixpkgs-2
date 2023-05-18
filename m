From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme: (Initial) Generation of multiple certs can be triggered concurrently, causing high system load
Date: Thu, 18 May 2023 01:28:34 +0000
Message-ID: <232505.c1552283590@nixpkgs.nixlore.dev>
In-Reply-To: <232505@nixpkgs.nixlore.dev>
References: <232505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232505#issuecomment-1552283590
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think if the CPU weight works then it's preferable to an overall quota, as it means an unloaded system can issue all the certificates faster rather than imposing a hard limit. (But I don't know if it will work; my experience with `nice`ing processes has been mixed.)
