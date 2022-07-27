From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update nrfutil and dependencies.
Date: Wed, 27 Jul 2022 20:45:23 +0000
Message-ID: <180075.c1197348589@nixpkgs.nixlore.dev>
In-Reply-To: <180075@nixpkgs.nixlore.dev>
References: <180075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180075#issuecomment-1197348589
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Since the package is already part of nixpkgs, it’s not adding a new package, so that commit message is fine in that regard. However, it would need the `python3Packages.` prefix, because it is in that subset (though this is a very minor detail).

Apart from that, this looks good — at least theoretically, since I can’t test it with hardware. Also thank you for adding extra description to the commit messages, this often saves time later on!
