From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtdeclarative: build qmlls
Date: Sat, 08 Apr 2023 16:14:20 +0000
Message-ID: <202223.c1500923947@nixpkgs.nixlore.dev>
In-Reply-To: <202223@nixpkgs.nixlore.dev>
References: <202223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202223#issuecomment-1500923947
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding it to `devTools` is a double edged sword, while it means a little bit smaller closure size for non-devs, it makes it harder to just edit qml files with lsp on (but not intending to actually build the application). I think it is fine to leave it in `$out`, qmlls can be helpful for these niche usecases.
