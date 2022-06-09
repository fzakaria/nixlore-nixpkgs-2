From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/printing: Add openFirewall option
Date: Thu, 09 Jun 2022 06:07:57 +0000
Message-ID: <176539.c1150709849@nixpkgs.nixlore.dev>
In-Reply-To: <176539@nixpkgs.nixlore.dev>
References: <176539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176539#issuecomment-1150709849
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem I see here is that when changing listenAddress to use another port, openFirewall opens up the wrong network port, correct?
