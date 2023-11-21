From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KMail Renders Blank Messages
Date: Tue, 21 Nov 2023 07:43:15 +0000
Message-ID: <160599.c1820388414@nixpkgs.nixlore.dev>
In-Reply-To: <160599@nixpkgs.nixlore.dev>
References: <160599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160599#issuecomment-1820388414
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I gave kde a try again after 5 years and was surprised this was still not fixed :)
With some strace I was able to find a way to make it load. I don't understand the whole problem space but here is a patch that fixes the issue: https://github.com/NixOS/nixpkgs/pull/268893
