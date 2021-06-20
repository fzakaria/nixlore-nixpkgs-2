From: "mebubo" <mebubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable: console.font not applied; systemd-vconsole-setup fails
Date: Sun, 20 Jun 2021 14:04:03 +0000
Message-ID: <124170.c864560084@nixpkgs.nixlore.dev>
In-Reply-To: <124170@nixpkgs.nixlore.dev>
References: <124170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124170#issuecomment-864560084
X-GitHub-Login: mebubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An update: this is still broken for me in nixos-unstable (as of 33d42ad7cf2769ce6364ed4e52afa8e9d1439d58), but fixed in nixos-21.05 (as of bad3ccd099ebe9a8aa017bda8500ab02787d90aa).

The fix https://github.com/NixOS/nixpkgs/pull/124971 still hasn't reached nixos-unstable or even master, but https://github.com/NixOS/nixpkgs/pull/125143 has reached nixos-21.05.
