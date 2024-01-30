From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: alsa-lib and alsa-plugins: impurities by default
Date: Tue, 30 Jan 2024 16:12:58 +0000
Message-ID: <187308.c1917391744@nixpkgs.nixlore.dev>
In-Reply-To: <187308@nixpkgs.nixlore.dev>
References: <187308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187308#issuecomment-1917391744
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't there an ALSA shim interface for PipeWire?

That sounds promising, but I'm not yet sure whether it fully solves the issues that lead to `ALSA_PLUGIN_DIR` fixups becoming necessary. Maybe someone knows how to apply the shim interface in actual cases that currently require `alsa-plugins`, e.g. https://github.com/NixOS/nixpkgs/issues/284069
