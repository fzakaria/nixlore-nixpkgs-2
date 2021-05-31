From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: don't use --reuse-key
Date: Mon, 31 May 2021 06:56:44 +0000
Message-ID: <124950.c851242870@nixpkgs.nixlore.dev>
In-Reply-To: <124950@nixpkgs.nixlore.dev>
References: <124950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124950#issuecomment-851242870
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think not re-using private keys is probably the saner default in terms of security and I made the wrong call originally. The shorter private key material lives the better =).
