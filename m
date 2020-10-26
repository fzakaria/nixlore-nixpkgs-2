From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: 19.03.12 -> 19.03.13
Date: Mon, 26 Oct 2020 14:08:40 +0000
Message-ID: <101752.c716570354@nixpkgs.nixlore.dev>
In-Reply-To: <101752@nixpkgs.nixlore.dev>
References: <101752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101752#issuecomment-716570354
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will make the dependencies conditional for containerd 1.3.x since they are not required for <=1.2.x or >=1.4.x, and Docker 18.09 still uses an older version, so we should not touch the Docker 18.09 derivation.
