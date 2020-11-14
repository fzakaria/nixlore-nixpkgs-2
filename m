From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zathura cannot load libpdf-mupdf.so
Date: Sat, 14 Nov 2020 09:08:23 +0000
Message-ID: <103723.c727171904@nixpkgs.nixlore.dev>
In-Reply-To: <103723@nixpkgs.nixlore.dev>
References: <103723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103723#issuecomment-727171904
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue was caused by e13120bb098f25ac552570c2f9ea5908ef102a50

libjpeg, jbig2dec, and libopenjpeg2 are no longer being linked to the zathura libpdf-mupdf.so library.
