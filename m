From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: Ensure continued availability of daemon socket
Date: Sun, 20 Feb 2022 13:40:36 +0000
Message-ID: <161059.c1046240693@nixpkgs.nixlore.dev>
In-Reply-To: <161059@nixpkgs.nixlore.dev>
References: <161059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161059#issuecomment-1046240693
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm I was under the assumption that the `.socket` unit would keep requests being buffered as the `.service` restarts. Are we accidentally restarting the `.socket` ? I know we had some bugs about that in the activation logic but I recall those were squashed recently.
