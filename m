From: "ccxvii" <ccxvii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MuPDF thinks it wasn't built with a new-enough FreeGLUT, yet there doesn't appear to exist a new-enough FreeGLUT for it
Date: Mon, 13 May 2024 15:41:39 +0000
Message-ID: <104017.c2108055380@nixpkgs.nixlore.dev>
In-Reply-To: <104017@nixpkgs.nixlore.dev>
References: <104017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104017#issuecomment-2108055380
X-GitHub-Login: ccxvii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MUPDF needs to built with its own fork of freeglut that adds clipboard access for copy & paste to work. I've tried to get those patches merged upstream, but was not successful.
