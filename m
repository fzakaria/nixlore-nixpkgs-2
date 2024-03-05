From: "Foxboron" <Foxboron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-tpm-agent: init at 0.3.1
Date: Tue, 05 Mar 2024 11:18:41 +0000
Message-ID: <249404.c1978530354@nixpkgs.nixlore.dev>
In-Reply-To: <249404@nixpkgs.nixlore.dev>
References: <249404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249404#issuecomment-1978530354
X-GitHub-Login: Foxboron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Of course! I didn't know this certain fox was okay with 0.3.0 :>

After implementing the ASN.1 TPM keys I don't really need to lock down the key format anymore. So it should be fine as the key would probably not need to be upgraded in the future.
