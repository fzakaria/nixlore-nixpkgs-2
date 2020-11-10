From: "pali" <pali@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pulseaudio: add hsphfpd support
Date: Tue, 10 Nov 2020 19:51:13 +0000
Message-ID: <103225.c724928980@nixpkgs.nixlore.dev>
In-Reply-To: <103225@nixpkgs.nixlore.dev>
References: <103225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103225#issuecomment-724928980
X-GitHub-Login: pali
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Patched pulseaudio, but without hsphfpd: this doesn't make too much sense, but it's explicitly supported in the code (see `legacy-hsp.c`)

This make sense too. Original pulseaudio HSP code is buggy. My patches fixes this (legacy) HSP code to work correctly and is loaded when hsphfpd daemon is running. So if you do not need HFP and HSP is enough then you can use pulseaudio also without hsphfpd.
