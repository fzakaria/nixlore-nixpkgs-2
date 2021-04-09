From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wpa_supplicant: allow both imperative and declarative networks
Date: Fri, 09 Apr 2021 20:35:39 +0000
Message-ID: <113716.c816957642@nixpkgs.nixlore.dev>
In-Reply-To: <113716@nixpkgs.nixlore.dev>
References: <113716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113716#issuecomment-816957642
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At first I didn't like the idea of patching `wpa_supplicant` itself, but then again failed to offer a more viable solution. So I thought about creating a new derivation, like `wpa_supplicant_ro` that includes native code patches. This way, an untouched version of `wpa_supplicant` would still be available in `nixpkgs`.
