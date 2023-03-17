From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/regreet: init
Date: Fri, 17 Mar 2023 22:44:55 +0000
Message-ID: <221075.c1474481297@nixpkgs.nixlore.dev>
In-Reply-To: <221075@nixpkgs.nixlore.dev>
References: <221075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221075#issuecomment-1474481297
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Untested; this looks good to me, I would ask though for an assertion regarding `services.greetd.enable` to protect the user.

> That way a user can set their own but it at least does something reasonable by default (assuming services.greetd.enable is turned on -- though maybe we can default-enable that too)

I think that enabling greetd should be entirely optional.

**Edit:** It clearly already is. Disregard me. Looks good.
