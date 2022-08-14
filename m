From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Imlib2: Add JPEGXL and Postscript support, make webp support optional
Date: Sun, 14 Aug 2022 10:57:15 +0000
Message-ID: <186492.c1214337961@nixpkgs.nixlore.dev>
In-Reply-To: <186492@nixpkgs.nixlore.dev>
References: <186492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186492#issuecomment-1214337961
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem with that is it would mean that hydra (and `nixpkgs-review`) would never build that support, and so it would be likely to break without anyone noticing. Sometimes we deal with this by having a "full" variant of the package, with everything enabled - i.e., `imlib2Full`. I don't know how useful this is for a library though, because choosing to use it in an application might take a bit of fiddly overriding. Would that approach satisfy _your_ needs?
