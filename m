From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: can't get machine FQDN when resolved is enabled
Date: Fri, 27 Oct 2023 10:26:23 +0000
Message-ID: <132646.c1782675082@nixpkgs.nixlore.dev>
In-Reply-To: <132646@nixpkgs.nixlore.dev>
References: <132646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132646#issuecomment-1782675082
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @Mic92 for https://github.com/NixOS/nixpkgs/issues/132646#issuecomment-1782594859

Maybe you have more context about this name resolution since you added this `::1` line in the hosts file.

@999eagle, could you try the same test with `services.nscd.enableNsncd = false;` to see if we hit the same behaviour with Nscd. It'd be handy to see if this is Nsncd related or not.
