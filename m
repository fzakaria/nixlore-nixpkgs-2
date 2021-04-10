From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: make sslCertificate and sslCertificateKey nullable
Date: Sat, 10 Apr 2021 20:50:04 +0000
Message-ID: <119039.c817200450@nixpkgs.nixlore.dev>
In-Reply-To: <119039@nixpkgs.nixlore.dev>
References: <119039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119039#issuecomment-817200450
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I prefer the suggestion of having an explicit `rejectSSL` option, I think, which would also help with discoverability next to the other settings - the addSSL/ssl_reject_handshake combo feels a bit odd to me.
