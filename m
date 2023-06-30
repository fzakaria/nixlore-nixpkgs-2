From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] deepin: some trivial updates, upstream changes reviewed
Date: Fri, 30 Jun 2023 02:24:16 +0000
Message-ID: <240467.c1614025240@nixpkgs.nixlore.dev>
In-Reply-To: <240467@nixpkgs.nixlore.dev>
References: <240467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240467#issuecomment-1614025240
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can cherry-pick `qt5integration` and `qt5platform-plugins` to a new pr and upgrade dtk together, but I am not sure whether the new dtk suite is compatible with DDE 20 software

`util-dfm` is generally updated together with `dde-file-manager ` and should also be in a separate pr

We can focus on other commits first, they should be merged smoothly
