From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cups crashing
Date: Thu, 17 Dec 2020 08:09:25 +0000
Message-ID: <107011.c747282223@nixpkgs.nixlore.dev>
In-Reply-To: <107011@nixpkgs.nixlore.dev>
References: <107011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107011#issuecomment-747282223
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you actually use `stable` for anything else? If its unused otherwise, then you *will* have to download a lot of stuff, because its just not present on your system yet (nix is a lazy language, so just having a reference in the source thats not actually used by your system config will not cause things to be downloaded).

That can't really be avoided with this approach, because the old version of `cups` simply depends on older (versions of) libraries, which are not / no longer present on your system..
8G is *a lot* though; thats not just `cups`, maybe some things that in turn depend on cups as well, but I have a hard time imagining how that adds up to 8G..
