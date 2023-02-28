From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Logseq fails to open external links
Date: Tue, 28 Feb 2023 07:09:18 +0000
Message-ID: <218471.c1447688562@nixpkgs.nixlore.dev>
In-Reply-To: <218471@nixpkgs.nixlore.dev>
References: <218471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218471#issuecomment-1447688562
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darn, i think it's best to revert the changes I made. Appimage-run unfortunately runs the extracted app image in a chroot env. I think that would need portals like snap or flatpak to successfully call other apps like Firefox and the like - or extra work to make everything work as normal and I'm not the guy for that.

If someone has time to create a PR that reverts my changes, please feel free to make it. I don't know if I'll have the time this week.

It will break exporting the graph, but that's a compromise we can make, IMO. If there are clojure developers out there who would like to contribute a fix directly to logseq, your contribution would be very welcome! Somebody already wrote the beginnings of a fix but abandoned it because of the contributor license agreement. 

I'm on my phone right now and can't search for the relevant links.
