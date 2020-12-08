From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Plasma 5.20
Date: Tue, 08 Dec 2020 18:23:52 +0000
Message-ID: <104810.c740819654@nixpkgs.nixlore.dev>
In-Reply-To: <104810@nixpkgs.nixlore.dev>
References: <104810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104810#issuecomment-740819654
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 
> 
> Besides the SDDM theme, I noticed that KWin compositing is broken. Also, the KPanel settings reverted to the default configuration.

There's something wrong with the panel and its effect on kwin... maximized windows don't take the panel into account anymore and just disappear behind the panel.
Not sure whether that's a problem on our side or upstream.
