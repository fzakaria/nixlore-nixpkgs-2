From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] marker: 2020.04.04.2 -> 2023.05.02
Date: Mon, 19 Jun 2023 02:46:10 +0000
Message-ID: <238319.c1596410569@nixpkgs.nixlore.dev>
In-Reply-To: <238319@nixpkgs.nixlore.dev>
References: <238319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238319#issuecomment-1596410569
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow I don't know about the [meson file rewriter](https://mesonbuild.com/Rewriter.html) before, LGTM.

We can probably drop `pandoc` from `buildInputs` if it is only [used as commandline tool](https://github.com/fabiocolacio/Marker/blob/2023.05.02/src/marker-exporter.c#L86), optionally we pass it to `gappsWrapperArgs` instead, but this is not related to this bump so :man_shrugging:
