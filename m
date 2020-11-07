From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mailman module in NixOS requires postfix even though Mailman supports other MTAs
Date: Sat, 07 Nov 2020 19:41:03 +0000
Message-ID: <102641.c723486153@nixpkgs.nixlore.dev>
In-Reply-To: <102641@nixpkgs.nixlore.dev>
References: <102641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102641#issuecomment-723486153
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Exim config is complicated enough as is, I'm not sure adding an intermediate layer from nix will help that much.

I also don't really see this integrating well with existing or other exim config. I'm honestly kind of surprised this works for postfix.
