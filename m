From: "kip93" <kip93@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Desktop menu entries are missing from many desktop applications
Date: Sat, 22 Oct 2022 09:42:07 +0000
Message-ID: <111467.c1287696005@nixpkgs.nixlore.dev>
In-Reply-To: <111467@nixpkgs.nixlore.dev>
References: <111467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111467#issuecomment-1287696005
X-GitHub-Login: kip93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just having a quick look through a few of these, at least some seem to already include a .desktop file. I'll try to take those available and expose them properly. Besides that, I think we could also just create `.Desktop` entries for those that do not include them. If they decide to add them upstream in the future we can delete our own and use those.

I can try and create these files on some of the upstream projects, but some might be easier than others (e.g., for `bristol` doesn't have the entry, and while it seems to be licensed GPL I can't even find the source code on their website, let alone how to contribute to it), and it could take a while to get them merged, so should we just limit ourselves and twiddle our thumbs waiting?
