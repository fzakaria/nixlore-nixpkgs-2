From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openjdk11: package is huger than expected
Date: Tue, 17 Nov 2020 15:06:18 +0000
Message-ID: <104038.c728989218@nixpkgs.nixlore.dev>
In-Reply-To: <104038@nixpkgs.nixlore.dev>
References: <104038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104038#issuecomment-728989218
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

adoptopenjdk also sets `with-debug-level=`: https://github.com/AdoptOpenJDK/openjdk-build/blob/a5bfc2d59b6114dd49b7f4046d55110fed482f68/sbin/build.sh#L294 and there is also `--disable-debug-symbols`
