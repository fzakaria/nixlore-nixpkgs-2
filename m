From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openocd-rp2040: init at version 0.12.0
Date: Thu, 10 Aug 2023 11:16:46 +0000
Message-ID: <179713.c1673027938@nixpkgs.nixlore.dev>
In-Reply-To: <179713@nixpkgs.nixlore.dev>
References: <179713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179713#issuecomment-1673027938
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin builds are failing, please either disable them by setting `platforms = platforms.linux;` (if darwin isn't supported) in the meta section or `broken = stdenv.isDarwin;` if it's supposed to work but doesn't. Might also be not too hard to fix since the current error message in the build log says it can't find a program.
