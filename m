From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kodi.packages.orftvthek: init at 0.12.3-1
Date: Mon, 03 Jan 2022 09:34:06 +0000
Message-ID: <153245.c1003968557@nixpkgs.nixlore.dev>
In-Reply-To: <153245@nixpkgs.nixlore.dev>
References: <153245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153245#issuecomment-1003968557
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you. Works perfectly well here!

I had nearly the same code, I was only missing the `pythonPath = lib`, and the update script thingies. What does the update script do by the way? Is this line required to enable automatic updates for Nixpkgs?

Further, I do not really understand the difference between Python dependencies, and Kodi modules providing Python dependencies. Why is there such a distinction? I guess Kodi-packaged Python dependencies are preferred over native Python libraries. Is that so? Is it possible to add a Python dependency not packaged as a Kodi dependency? Thank you again for your fast replies and your work!
