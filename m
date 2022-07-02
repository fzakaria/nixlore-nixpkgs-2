From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] libfido2: 1.10.0 -> 1.11.0 and refactor to enable NFC support via pcsc
Date: Sat, 02 Jul 2022 13:38:33 +0000
Message-ID: <179472.r1026758683@nixpkgs.nixlore.dev>
In-Reply-To: <179472@nixpkgs.nixlore.dev>
References: <179472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179472#pullrequestreview-1026758683
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would be nice to separate the `bluez`, `pcslite`, `python-dbusmock`, `dbus` and `polkit` changes into a separate commits, since they are independent from each other and from the `libfido2` ones.
