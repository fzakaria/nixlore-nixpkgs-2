From: "kristoff3r" <kristoff3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pwntools: Allow to use any debugger
Date: Mon, 24 Aug 2020 20:59:17 +0000
Message-ID: <95870.c679363015@nixpkgs.nixlore.dev>
In-Reply-To: <95870@nixpkgs.nixlore.dev>
References: <95870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95870#issuecomment-679363015
X-GitHub-Login: kristoff3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the updated testing description, I've tested it and it works, so LGTM.

The error was probably because I used a non-pure shell on a Debian machine at work, I'm too used to not having python installed globally anymore.
