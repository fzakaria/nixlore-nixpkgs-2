From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/regreet: init
Date: Fri, 17 Mar 2023 17:12:21 +0000
Message-ID: <221075.c1474153241@nixpkgs.nixlore.dev>
In-Reply-To: <221075@nixpkgs.nixlore.dev>
References: <221075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221075#issuecomment-1474153241
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Untested; this looks good to me, I would ask though for an assertion regarding `services.greetd.enable` to protect the user.
> 
> What should the assertion check? If we go Lily's route, the greetd service will be enabled by default, in which case I can only imagine adding a trace to let the user know greetd is enabled (but even that may not be necessary).

Whatever makes sense in the context. :)
Going Lily's route is a good idea I think.
