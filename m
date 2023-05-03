From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QT6 applications: Plugin uses incompatible Qt library
Date: Wed, 03 May 2023 01:20:45 +0000
Message-ID: <227795.c1532344839@nixpkgs.nixlore.dev>
In-Reply-To: <227795@nixpkgs.nixlore.dev>
References: <227795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227795#issuecomment-1532344839
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the qt plugins part (which is mostly a cosmetic issue), I think it's not worthwhile patching qt. Can you give some example on this breaking QML applications? Maybe we can just drop the globally set `QML2_IMPORT_PATH` variable.
