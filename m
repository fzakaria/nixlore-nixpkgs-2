From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions: Auto-update: 26 new, 70 changed.
Date: Thu, 10 Jun 2021 10:34:52 +0000
Message-ID: <126412.c858510449@nixpkgs.nixlore.dev>
In-Reply-To: <126412@nixpkgs.nixlore.dev>
References: <126412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126412#issuecomment-858510449
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I totally agree with you. But it is how it is, and the alternatives I've considered so far weren't any better (I once tried collision resolution over *all* extensions, but then there were dozens with the same name, and most of them long dead). It's also going to be fun in future updates, because we're probably bound to keep the renames forever. (I commented out the 3.38 renames but that was only possible because I didn't have to care about backwards compatibility yet.)
