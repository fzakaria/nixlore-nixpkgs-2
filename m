From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texinfo: Depend on gettext on Darwin
Date: Mon, 07 Sep 2020 12:36:17 +0000
Message-ID: <97289.c688296845@nixpkgs.nixlore.dev>
In-Reply-To: <97289@nixpkgs.nixlore.dev>
References: <97289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97289#issuecomment-688296845
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is sufficient to build a stdenv on Darwin. Note that it requires reverting fb777be7d2925ec0e97783ce5e3a0136361dc0a8, which is already reverted in staging (e560459c5b06ce1351ae5eb8988f8ce87602058a).
