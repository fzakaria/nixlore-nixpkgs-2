From: "priegger" <priegger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions: fix aliases
Date: Tue, 24 Nov 2020 23:04:19 +0000
Message-ID: <104796.c733283297@nixpkgs.nixlore.dev>
In-Reply-To: <104796@nixpkgs.nixlore.dev>
References: <104796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104796#issuecomment-733283297
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

I used an overlay with rev 348ffdf. I installed vscode-with-extensions with vscodium, some extensions from nixpkgs (some regular, the ms-vscode.Go alias, ms-vscode.cpptools which were removed by the old alias logic) as well as some extensions from the vscode marketplace.

The extensions seem to be ok. I can jump to function definitions in go files, I can jump to variable definitions in c files.
