From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] systems/architecture: bump default architecture to x86-64-v2
Date: Sun, 19 Feb 2023 07:26:27 +0000
Message-ID: <202526.c1435914201@nixpkgs.nixlore.dev>
In-Reply-To: <202526@nixpkgs.nixlore.dev>
References: <202526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202526#issuecomment-1435914201
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change would mean I need to replace my firewall. It's not the end of the world of course, but I am definitely in the "let's get some numbers"-camp before moving ahead with this.

And asking people how they "feel" things are before and after this change is completely and utterly worthless. 

To me, this comes down to:

1. either we can measure the resulting performance boost (and as it turns out, some workloads seem to be slower too, so we absolutely need to know what those are), or
2. we have architectural reasons for doing this

If it's none of the above, what exactly do we gain?
