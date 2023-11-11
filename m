From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Activation script breaks bind mounted files
Date: Sat, 11 Nov 2023 16:13:03 +0000
Message-ID: <247065.c1806854952@nixpkgs.nixlore.dev>
In-Reply-To: <247065@nixpkgs.nixlore.dev>
References: <247065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247065#issuecomment-1806854952
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tejing1 Looking more into the linked stack-exchange post, I'm feeling more and more that the kernel is misbehaving by not allowing the bind mount. I'll try allowing unlinked sources to be mounted, just to check what happens.
