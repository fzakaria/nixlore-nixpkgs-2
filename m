From: "Sveske-Juice" <Sveske-Juice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Transmission daemon cannot connect to trackers on unstable channel
Date: Thu, 22 May 2025 16:16:57 +0000
Message-ID: <98904.c2901830356@nixpkgs.nixlore.dev>
In-Reply-To: <98904@nixpkgs.nixlore.dev>
References: <98904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98904#issuecomment-2901830356
X-GitHub-Login: Sveske-Juice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

None of the solutions stated here seems to work for me. I am running transmission inside a [microvm](https://github.com/astro/microvm.nix) that has NAT configured. But it still repeats:
```
Could not connect to tracker
Retrying announce in x seconds...
```
DNS works fine in the microvm so i can't find the issue.
