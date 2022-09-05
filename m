From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd journal remote and related
Date: Mon, 05 Sep 2022 07:07:00 +0000
Message-ID: <189277.rc962553171@nixpkgs.nixlore.dev>
In-Reply-To: <189277.rc960743677@nixpkgs.nixlore.dev>
References: <189277@nixpkgs.nixlore.dev> <189277.rc960743677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189277#discussion_r962553171
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/common/systemd-journal-remote/ca.cert.pem b/nixos/tests/common/systemd-journal-remote/ca.cert.pem
> @@ -0,0 +1,20 @@
> +-----BEGIN CERTIFICATE-----

Which makes me think that the generate cert should really be a `nix-shell` script instead, I'll change it to that.
