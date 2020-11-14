From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zathura cannot load libpdf-mupdf.so
Date: Sat, 14 Nov 2020 09:15:33 +0000
Message-ID: <103723.c727172733@nixpkgs.nixlore.dev>
In-Reply-To: <103723@nixpkgs.nixlore.dev>
References: <103723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103723#issuecomment-727172733
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libmupdf is not being linked either, which is probably the real culprit since mupdf is able to open PDFs without this issue.
