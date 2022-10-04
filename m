From: "jlamur" <jlamur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] configure widevine for qutebrowser
Date: Tue, 04 Oct 2022 22:29:16 +0000
Message-ID: <194479.c1267660152@nixpkgs.nixlore.dev>
In-Reply-To: <194479@nixpkgs.nixlore.dev>
References: <194479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194479#issuecomment-1267660152
X-GitHub-Login: jlamur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a quick question regarding the platform restriction: since `widevine-cdm` is already restricted to `x84_64-linux`, isn't it enough for `qutebrowser` to become incompatible with other platforms when `enableWideVine` is enabled (since `qutebrowser` depends on `widevine-cdm`)?

In other words: do I really need to update the platforms of `qutebrowser` to `x84_64-linux` (when `enableWideVine` is true)?
