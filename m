From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: fix segfaults on ppc64
Date: Sat, 31 Oct 2020 08:31:15 +0000
Message-ID: <101315.c719903235@nixpkgs.nixlore.dev>
In-Reply-To: <101315@nixpkgs.nixlore.dev>
References: <101315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101315#issuecomment-719903235
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Afaict nix uses the default boost, which is still 1.69, so I still get the segfaults without this patch. Getting nix working reliably seems like core functionality so I'm hoping to save others the same headache - I'm not aware of any other packages using boost-context but applying the patch liberally like this should fix them for free.

I'd like to thank you for laying the groundwork for ppc64le on nix, there's no way I could've gotten it up and running without all the work you did. If you're thinking about diving back in, I've been able to get most of the software I use up and running, so I'd be happy to share patches to avoid duplication of effort.
