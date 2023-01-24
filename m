From: "9ary" <9ary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build the large Terminus font into the kernel
Date: Tue, 24 Jan 2023 09:29:15 +0000
Message-ID: <210205.c1401623260@nixpkgs.nixlore.dev>
In-Reply-To: <210205@nixpkgs.nixlore.dev>
References: <210205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210205#issuecomment-1401623260
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following up on the above discussion, I've reverted the defaults to their original values. I've also clarified the documentation a little more.

I think it might also be sensible to change the default console.font to ter-v16n for the extended charset. But Lat2-Terminus16 is part of kbd, and it's the only variant of it that's in there, so it doesn't add any extra packages to the default configuration.
