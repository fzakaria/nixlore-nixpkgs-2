From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ruby 2.x GC.enable_stats shouldn't be there
Date: Fri, 04 Nov 2022 19:25:42 +0000
Message-ID: <199444.c1304061124@nixpkgs.nixlore.dev>
In-Reply-To: <199444@nixpkgs.nixlore.dev>
References: <199444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199444#issuecomment-1304061124
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with you that stock Ruby should be as stock as possible.

Perhaps there is still something that could be improved as well in either rails express or barnes. For example, does the stats feature patched by rails express have a different API than in Ruby 1.x, in which case reusing an old method is asking for trouble, or is barnes using the stats method to detect other features of Ruby 1.x that can better be done with additional feature detection?

I'm poking my nose in an area in which I'm not too knowledgeable, so I don't mind digging more on my own to answer my questions. By chance do you have a simple reproducer I could play around with?
