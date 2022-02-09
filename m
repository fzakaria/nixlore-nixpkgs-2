From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [21.11] firefox, firefox-bin: 96.0.3 -> 97.0; firefox-esr: 91.5.1esr -> 91.6.0esr
Date: Wed, 09 Feb 2022 11:22:08 +0000
Message-ID: <158663.c1033654540@nixpkgs.nixlore.dev>
In-Reply-To: <158663@nixpkgs.nixlore.dev>
References: <158663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158663#issuecomment-1033654540
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what we should do with `nss` versions on 21.11.  Right now we have 3.73.0, and I have no idea how to check if some non-current version has security issues (or other significant issues).  For ESR Mozilla maintains 3.68.x, but we're past that, so I'm not sure if downgrading the global default is a good idea.
