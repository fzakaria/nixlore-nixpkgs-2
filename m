From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bazel: 3.3.1 -> 3.7.2
Date: Tue, 22 Dec 2020 20:14:25 +0000
Message-ID: <105439.c749754914@nixpkgs.nixlore.dev>
In-Reply-To: <105439@nixpkgs.nixlore.dev>
References: <105439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105439#issuecomment-749754914
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you try to revert [473b341](https://github.com/NixOS/nixpkgs/commit/473b341fb1aa01c23eb0ed942a03463cf029e21b)? 

Yes, uri-canva verified that it works again when reverting that commit. (see https://github.com/NixOS/nixpkgs/pull/105439#issuecomment-738364700)
 
> If that works, can you try setting up ldflags to include the `-macosx_version_min 10.12` option?

Tried that, but ran into a different error. Interestingly, *removing* that option from the libmodplug linker flags made it build again successfully. (see https://github.com/NixOS/nixpkgs/issues/105573)
