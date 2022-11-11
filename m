From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `samba` cross-compilation fails
Date: Fri, 11 Nov 2022 14:31:12 +0000
Message-ID: <200638.c1311765373@nixpkgs.nixlore.dev>
In-Reply-To: <200638@nixpkgs.nixlore.dev>
References: <200638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200638#issuecomment-1311765373
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll look into it. The reason I switched from `wafHook` to their `configure` script was that when I was doing the update, the fact that we were calling the waf stuff directly lead to it not configuring and saying something along the lines of "use the configure script!".
