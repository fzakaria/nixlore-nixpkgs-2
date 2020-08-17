From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fontconfig_210: remove package
Date: Mon, 17 Aug 2020 10:45:01 +0000
Message-ID: <93562.c674807267@nixpkgs.nixlore.dev>
In-Reply-To: <93562@nixpkgs.nixlore.dev>
References: <93562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93562#issuecomment-674807267
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS module `fonts.fontconfig.penultimate` still relies on `fontconfig_210` and will trip the assertion. I suppose that the code which generates the fontconfig 2.10 caches in that module can be deleted.
