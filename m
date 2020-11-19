From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MuPDF thinks it wasn't built with a new-enough FreeGLUT, yet there doesn't appear to exist a new-enough FreeGLUT for it
Date: Thu, 19 Nov 2020 11:53:31 +0000
Message-ID: <104017.c730323605@nixpkgs.nixlore.dev>
In-Reply-To: <104017@nixpkgs.nixlore.dev>
References: <104017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104017#issuecomment-730323605
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://git.ghostscript.com/?p=mupdf.git;a=commit;h=06c999fec01863a90824ba2f9f3ce98ea1a967d3, they bundle a modified version of FreeGLUT. They probably bumped the `GLUT_API_VERSION` in that bundled version..
