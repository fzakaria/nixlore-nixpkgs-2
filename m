From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tpm2-tss-engine
Date: Mon, 21 Dec 2020 11:35:27 +0000
Message-ID: <107298.c748928251@nixpkgs.nixlore.dev>
In-Reply-To: <107298@nixpkgs.nixlore.dev>
References: <107298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107298#issuecomment-748928251
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If someone needs a starting point: https://git.beyermatthi.as/nixpkgs/log/?h=init-tpm2-tss-engine

I started it but I do not have enough time right now. It fails during compilation because it tries to create symbolic links in the openssl installation (probably submit this as bug report to upstream).
