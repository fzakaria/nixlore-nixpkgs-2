From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fake-background-webcam: init at unstable-2023-05-15
Date: Sun, 30 Jan 2022 16:44:02 +0000
Message-ID: <153255.c1025182113@nixpkgs.nixlore.dev>
In-Reply-To: <153255@nixpkgs.nixlore.dev>
References: <153255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153255#issuecomment-1025182113
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not quite, if you have `opencv-contrib-python` installed and a package requests `opencv-python` (a strict subset) - pip will fail (that is, it will download and install `opencv-python`; you'll have both packages "installed", and the latter would overwrite files of the former, because pip never checks). Similarly, if you have `opencv-python` installed, and a package (e.g. imgaug) asks for `opencv-python-headless` (strict subset), pip will fail

Can't they just be symlinks to each other? Or at least have so that it exports both packages?
