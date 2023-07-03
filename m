From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode-langservers-extracted: expose vscode-eslint, switch to vscodium
Date: Mon, 03 Jul 2023 19:25:38 +0000
Message-ID: <239650.c1619044028@nixpkgs.nixlore.dev>
In-Reply-To: <239650@nixpkgs.nixlore.dev>
References: <239650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239650#issuecomment-1619044028
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@linsui, I didn't test making that change, but I did just look at the contents of `${vscodium}/Applications/VSCodium.app/Contents/Resources/app/extensions` and it does seem like all the required files are there, so it looks like this should be possible.
