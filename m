From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Polymc fails to run game
Date: Sun, 24 Apr 2022 17:40:39 +0000
Message-ID: <170116.c1107885837@nixpkgs.nixlore.dev>
In-Reply-To: <170116@nixpkgs.nixlore.dev>
References: <170116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170116#issuecomment-1107885837
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nvm. I began to think, that this is due to a driver mismatch and then remembered that polymc tracks the path of the jdk used. I fixed it by just changing the path of the jdk using the autodetect menu
