From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wpa_supplicant: allow both imperative and declarative networks
Date: Sat, 20 Feb 2021 13:54:03 +0000
Message-ID: <113716.c782668541@nixpkgs.nixlore.dev>
In-Reply-To: <113716@nixpkgs.nixlore.dev>
References: <113716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113716#issuecomment-782668541
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe you can try overriding systemd service's script attribute to combine configFile and /etc/wpa_supplicant.conf into a single file and then feed that file to -c argument.

Can you elaborate? As soon as wpa_supplicant writes to this file, declarative changes will be modified.
