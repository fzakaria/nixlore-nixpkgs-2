From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client segmentation fault on nixos-unstable
Date: Sat, 29 May 2021 20:12:05 +0000
Message-ID: <119029.c850892295@nixpkgs.nixlore.dev>
In-Reply-To: <119029@nixpkgs.nixlore.dev>
References: <119029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119029#issuecomment-850892295
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh. I'm sorry, I wanted to actually dive some more into this and figure out a way to make the migration to 21.05 more seamless, but it looks like I'm way late and 21.05 already forked anyway so it's too late to add this kind of workarounds to the build…

I can confirm that the `rm -r ~/.cache/Nextcloud` workaround worked for me too, so let's close as you were suggesting.

Thank you for the solution!
