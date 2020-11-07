From: "yurkobb" <yurkobb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tor-browser-bundle-bin: fix (noscript) extension startup
Date: Sat, 07 Nov 2020 09:50:23 +0000
Message-ID: <102622.c723424873@nixpkgs.nixlore.dev>
In-Reply-To: <102622@nixpkgs.nixlore.dev>
References: <102622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102622#issuecomment-723424873
X-GitHub-Login: yurkobb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for investing time into this... I'm too unfamiliar with the architecture of the profile to understand what is going on. I was thinking though - is there a possibility of an altogether different way of using TBB at all, perhaps by using [buildFHSUserEnv](https://nixos.org/manual/nixpkgs/stable/#sec-fhs-environments) and run the unmodified TBB from torproject.org? This way it would self-manage its installation wherever we install it, per-user. What do you think?
