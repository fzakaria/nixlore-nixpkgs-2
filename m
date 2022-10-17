From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wine fails to launch anything
Date: Mon, 17 Oct 2022 11:33:34 +0000
Message-ID: <189567.c1280717189@nixpkgs.nixlore.dev>
In-Reply-To: <189567@nixpkgs.nixlore.dev>
References: <189567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189567#issuecomment-1280717189
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did reproduce this behavior with my old `.wine` directory, but when deleting & recreating, it worked with `WINEARCH=win32` as well as `WINEARCH=win64` on `wine-7.17 (Staging)`.

Could you try to reproduce this on current unstable or master?
