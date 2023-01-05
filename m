From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AppStream data missing from Firefox packages
Date: Thu, 05 Jan 2023 13:28:21 +0000
Message-ID: <209116.c1372216282@nixpkgs.nixlore.dev>
In-Reply-To: <209116@nixpkgs.nixlore.dev>
References: <209116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209116#issuecomment-1372216282
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We build from the same source tarball that contains the flatpak support files, though. So while it is true that the AppStream data does not *automatically* become part of the build, we can still use the upstream AppStream data during the build as far as I can tell, by just copying/generating it into the correct location in the package.

(I think this is what Fedora/Ubuntu/etc. are doing?)
