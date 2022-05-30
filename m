From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lm4tools: init at 0.1.3
Date: Mon, 30 May 2022 01:12:16 +0000
Message-ID: <175052.c1140575180@nixpkgs.nixlore.dev>
In-Reply-To: <175052@nixpkgs.nixlore.dev>
References: <175052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175052#issuecomment-1140575180
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While trying to get `lm4tools` to compile for `minGW64`, I ran into a build error for `libusb1` (`lm4tools`' only dep) when building for Windows (i.e. `np.pkgsCross.mingwW64.libusb1`); I've included [a fix](https://github.com/NixOS/nixpkgs/pull/175052/commits/9f3606ea12b2e003771b546b8ec0232e6ace8a5a) for that build error on this branch but I can spin that off into its own PR if required.
