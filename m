From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.jaxlibWithCuda` build failure on x86_64-linux as of `891d0226`
Date: Mon, 18 Apr 2022 16:37:26 +0000
Message-ID: <169148.c1101550929@nixpkgs.nixlore.dev>
In-Reply-To: <169148@nixpkgs.nixlore.dev>
References: <169148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169148#issuecomment-1101550929
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm observing this `__throw_bad_array_new_length` error with many more packages (e.g. `katago`). I'd expect it would've been introduced introduced elsewhere than in openscad commit?
