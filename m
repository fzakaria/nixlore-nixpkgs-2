From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcscd's nixos module by default returns policykit auth errors
Date: Thu, 29 Apr 2021 20:19:29 +0000
Message-ID: <121121.c829568277@nixpkgs.nixlore.dev>
In-Reply-To: <121121@nixpkgs.nixlore.dev>
References: <121121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121121#issuecomment-829568277
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. This matches what I was finding lsat night while investigating my own pcscd not working. And I get the fix/workaround, but ... how did this work before? Was the module pulling pcsclite into the environment prior to the change to use upstream units, or?

I'm pretty confident that I was indeed using pc/sc and pcscd successfully just a few weeks ago?
