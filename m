From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt6.qtbase: qmake looking for lrelease in wrong package
Date: Mon, 06 Feb 2023 02:17:13 +0000
Message-ID: <214765.c1418399378@nixpkgs.nixlore.dev>
In-Reply-To: <214765@nixpkgs.nixlore.dev>
References: <214765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214765#issuecomment-1418399378
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's actually logical to patch qtPrepareTool to locate binaries in PATH, or we would have to setup an additional search path, maybe QT_TOOL_PATH or something.
