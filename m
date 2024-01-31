From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openssh: add support for authorized principals
Date: Wed, 31 Jan 2024 19:35:11 +0000
Message-ID: <259425.c1919799983@nixpkgs.nixlore.dev>
In-Reply-To: <259425@nixpkgs.nixlore.dev>
References: <259425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259425#issuecomment-1919799983
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe the documentation could mention, that this is meant to be used with `services.openssh.extraConfig = "TrustedUserCAKeys <some_cert_file>";` and how to sign an SSH public key and use that signed key or at least link the documentation that explains it. @aanderse
