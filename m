From: "leotaku" <leotaku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sddm: Grant SDDM access to icons in home directories
Date: Sun, 09 Jan 2022 23:42:04 +0000
Message-ID: <154152.c1008447970@nixpkgs.nixlore.dev>
In-Reply-To: <154152@nixpkgs.nixlore.dev>
References: <154152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154152#issuecomment-1008447970
X-GitHub-Login: leotaku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Alternatively `sddm` can look in a directory other than home, right?

Correct, it can also look for icons in the directory specified by the `FacesDir` setting, which defaults to `/usr/share/sddm/faces/`.
