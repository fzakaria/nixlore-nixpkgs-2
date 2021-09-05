From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: displaycal-3.8.9.3 depends on broken python2.7-Pillow-6.2.2
Date: Sun, 05 Sep 2021 18:31:50 +0000
Message-ID: <124590.c913203487@nixpkgs.nixlore.dev>
In-Reply-To: <124590@nixpkgs.nixlore.dev>
References: <124590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124590#issuecomment-913203487
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How does displaycal depend on pillow?

It is not mentioned in https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/graphics/displaycal/default.nix and even `nix why-depends` claims 'nixpkgs.displaycal' does not depend on 'nixpkgs.python2.pkgs.pillow'.

No results for https://hub.displaycal.net/?post_type=issue&s=pillow.

A way to fix this would be to update displaycal to python 3, but i'm not sure if they are doing that. The project seem pretty inactive.

Issue for python 3 support: https://hub.displaycal.net/issue/17813/

Other distros have removed the package. It's the only tool i know for the task, so it would be very bad to abandon it.
