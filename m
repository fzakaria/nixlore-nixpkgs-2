From: "Cogitri" <Cogitri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] asusctl: init at 4.0.6
Date: Tue, 21 Dec 2021 09:47:21 +0000
Message-ID: <147786.c998628501@nixpkgs.nixlore.dev>
In-Reply-To: <147786@nixpkgs.nixlore.dev>
References: <147786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147786#issuecomment-998628501
X-GitHub-Login: Cogitri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  asusd can't seem to read an efivar, which I have confirmed is there.

I think it actually _can_ read the file, but it can't write to it since efivars is mounted as ro. I don't think we have an option in NixOS to remount it as r-w, so I'm not sure if we can do something about that.
