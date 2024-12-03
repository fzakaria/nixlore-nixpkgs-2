From: "MatthiasvB" <MatthiasvB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: WebGL stopped working in Firefox
Date: Tue, 03 Dec 2024 14:35:32 +0000
Message-ID: <216493.c2514738688@nixpkgs.nixlore.dev>
In-Reply-To: <216493@nixpkgs.nixlore.dev>
References: <216493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216493#issuecomment-2514738688
X-GitHub-Login: MatthiasvB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just updated to 24.11 today. `hardware.opengl.enable` has been renamed to `hardware.graphics.enable`, which I've switched out. I also removed a kernel version pin I used to have (for an audio issue). And now, WebGL is broken in Firefox (but not in Chromium).

Edit: The kernel pin does not fix the issue

Edit: Nevermind, I'd forgotten that Firefox was installed using Home-Manager and actually forgot to rebuild that as well, which caused the problem
