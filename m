From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add vend support to go-modules
Date: Mon, 29 Jun 2020 02:50:25 +0000
Message-ID: <89453.c650873206@nixpkgs.nixlore.dev>
In-Reply-To: <89453@nixpkgs.nixlore.dev>
References: <89453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89453#issuecomment-650873206
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll clarify my position:

I was going to merge this and noticed that two packages weren't included without being mentioned so I asked about them.

I think we both agree that `runVend` should work for these packages but it doesn't.

If we can't get those packages to work with `runVend` we should find out why so we have some assurance that it isn't going stop working for the packages it does currently work with.
