From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonmail-bridge: 1.2.3-1 -> 1.5.0
Date: Mon, 09 Nov 2020 17:24:10 +0000
Message-ID: <103037.c724156470@nixpkgs.nixlore.dev>
In-Reply-To: <103037@nixpkgs.nixlore.dev>
References: <103037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103037#issuecomment-724156470
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed another problem. It seems that the binary is storing a timestamp to represent the [build time](https://github.com/ProtonMail/proton-bridge/blob/9a7765000489155f89844fe1fea75b971f9560ef/Makefile#L28). This is going to be problematic for the [r13y effort](https://r13y.com/). Can you please either set it to EPOCH 0 or set it to empty string? I'd pick whichever looks nicer in the output of `--version`.
