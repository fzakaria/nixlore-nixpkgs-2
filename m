From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clevis: init & support for zfs, bcachefs and luks
Date: Mon, 13 Nov 2023 19:05:43 +0000
Message-ID: <257525.c1808839339@nixpkgs.nixlore.dev>
In-Reply-To: <257525@nixpkgs.nixlore.dev>
References: <257525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257525#issuecomment-1808839339
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nice work, really looking forward to get full support for Clevis and Tang into NixOS.

Thank you for your review!

> Have you considered adding support for unlocking LUKS devices directly bound to clevis where the JWE is stored in the LUKS header? This allows for not having to provide a separate key in the configuration.

We did know about this possibility but that's not the approach we chose because it looks more specific than what we were able to do with the other filesystem. I still think it would be interesting to implement that possibility as well in the future :)
