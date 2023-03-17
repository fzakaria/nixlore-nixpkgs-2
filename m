From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/regreet: init
Date: Fri, 17 Mar 2023 22:49:53 +0000
Message-ID: <221075.c1474484890@nixpkgs.nixlore.dev>
In-Reply-To: <221075@nixpkgs.nixlore.dev>
References: <221075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221075#issuecomment-1474484890
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think that enabling greetd should be entirely optional.
> 
> Edit: It clearly already is. Disregard me. Looks good.

Heh, it happens (I was typing a response until I saw the edit)

Would adding a line in the docs saying you can explicitly opt-out with `services.greetd.enable = false` help?
