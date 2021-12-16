From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: wxwidgets: fix build on darwin
Date: Thu, 16 Dec 2021 15:04:01 +0000
Message-ID: <150908.c995900174@nixpkgs.nixlore.dev>
In-Reply-To: <150908@nixpkgs.nixlore.dev>
References: <150908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150908#issuecomment-995900174
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additionally, the reason I only enabled darwin builds on `wxGTK30` and not `wxGTK31` is that for 3.1, the build fails on my machine with because of https://github.com/NixOS/nixpkgs/blob/c81e01e9b9ce248cfd15d28926fd286efe2374f4/pkgs/development/libraries/wxwidgets/3.1/default.nix#L90, with ``--enable-universal-binaries`` being considered an invalid option, while it worked fine for 3.0.
