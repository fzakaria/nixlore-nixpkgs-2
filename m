From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia_18: init at 1.8.1
Date: Sun, 25 Sep 2022 09:52:13 +0000
Message-ID: <191926.c1257158277@nixpkgs.nixlore.dev>
In-Reply-To: <191926@nixpkgs.nixlore.dev>
References: <191926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191926#issuecomment-1257158277
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Fri 23 Sep 2022, Nick Cao wrote:
> 
> @ninjin I've switched to use the vendored copy of LLVM, any remaining concerns?

Not really. Also thank you Alex and Elliot for weighing in.

I went back and looked at how much we diverged with vendoring between your expression and my old one and it actually ended up being fairly similar. I wrote “The Julia project vendors its dependencies and not-yet-upstreamed patches are common” for LLVM and libuv and we both vendored them. I then wrote “Libraries created/maintained by the Julia project” for libm, utf8proc, and openlibm where we are in agreement to vendor them, apart from you opting not to vendor utf8proc. Just noting this here mostly for my own record to reflect on how I failed to get the package working properly.

So, squash the commits and then merge?

Lastly, best of luck. You are braver than me after having my arse whooped my trying to package Julia in the past. Do poke if you think I can help in the future and I will try to find the cycles.
