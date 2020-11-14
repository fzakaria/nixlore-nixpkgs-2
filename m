From: "yeetpro420" <yeetpro420@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zathura cannot load libpdf-mupdf.so
Date: Sat, 14 Nov 2020 00:12:28 +0000
Message-ID: <103723.c727094901@nixpkgs.nixlore.dev>
In-Reply-To: <103723@nixpkgs.nixlore.dev>
References: <103723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103723#issuecomment-727094901
X-GitHub-Login: yeetpro420
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as a temporary fix you can add 
`zathura = super.zathura.override { useMupdf = false };`
as an overlay
