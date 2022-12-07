From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.@zwave-js/server: init at 1.24.0
Date: Wed, 07 Dec 2022 20:41:01 +0000
Message-ID: <197149.c1341568403@nixpkgs.nixlore.dev>
In-Reply-To: <197149@nixpkgs.nixlore.dev>
References: <197149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197149#issuecomment-1341568403
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would you mind converting this package to use `buildNpmPackages` instead? That would make maintaining it much more sustainable.
