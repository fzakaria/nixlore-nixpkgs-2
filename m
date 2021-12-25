From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age-plugin-yubikey: init at 0.2.0
Date: Sat, 25 Dec 2021 22:48:09 +0000
Message-ID: <152042.r840039981@nixpkgs.nixlore.dev>
In-Reply-To: <152042@nixpkgs.nixlore.dev>
References: <152042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152042#pullrequestreview-840039981
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works fine with a YubiKey 5C Nano on `aarch64-darwin`.

Created a new key through the TUI of `age-plugin-yubikey`, encrypted a secret with the resulting `age1yubikey*` recipient, and decrypted it with the corresponding identity using `age-plugin-yubikey`.
