From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: davinci-resolve: error while loading shared libraries: libc++.so.1
Date: Wed, 26 Oct 2022 18:55:40 +0000
Message-ID: <193750.c1292469658@nixpkgs.nixlore.dev>
In-Reply-To: <193750@nixpkgs.nixlore.dev>
References: <193750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193750#issuecomment-1292469658
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have this issue on unstable, so i don't know if we should fix this only on stable. We will soon have a new release and one can easily use the version from unstable.

We could mark it as broken, so people don't build it just to find out it does not start.
