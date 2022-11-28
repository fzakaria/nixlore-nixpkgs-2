From: "jkozak" <jkozak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bun fails at startup
Date: Mon, 28 Nov 2022 08:51:08 +0000
Message-ID: <202331.c1328731737@nixpkgs.nixlore.dev>
In-Reply-To: <202331@nixpkgs.nixlore.dev>
References: <202331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202331#issuecomment-1328731737
X-GitHub-Login: jkozak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that's it.  Thanks very much!  Should have RTFM'd the upstream docs.

As a quick hack I created a `bun-baseline` package which builds the `baseline` variant - this does actually start but I haven't tried to do anything substantive.  Let me know if you'd like a copy.
