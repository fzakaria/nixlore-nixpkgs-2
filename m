From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enhancement: include meta.inputLicenses and meta.outputLicenses
Date: Wed, 05 Jun 2024 13:49:35 +0000
Message-ID: <216571.c2150014929@nixpkgs.nixlore.dev>
In-Reply-To: <216571@nixpkgs.nixlore.dev>
References: <216571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216571#issuecomment-2150014929
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The example that comes to my mind is aegisub, whose source code is BSD but it links with GPLed libraries.

Isn't that already pictured by the dependency tree? If a direct dependency is GPL, then probably the linked output is also affected by that.

So, I don't think there is a need for any new meta attributes here.
