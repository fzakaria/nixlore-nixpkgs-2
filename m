From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] birdtray: fix qttranslations path
Date: Wed, 17 Jun 2020 06:56:44 +0000
Message-ID: <90585.c645189523@nixpkgs.nixlore.dev>
In-Reply-To: <90585@nixpkgs.nixlore.dev>
References: <90585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90585#issuecomment-645189523
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just found out it does launch on wayland!
> Just prefix `QT_QPA_PLATFORM="xcb"` when running, then it works!
> 
> Yeah, I'm not sure which translations are the problem, but this patch removes the error, so I guess it is needed?

This likely enforces xwayland.
