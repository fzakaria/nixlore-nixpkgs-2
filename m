From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt{5,6}: disable QML disk cache by default
Date: Fri, 21 Oct 2022 03:38:09 +0000
Message-ID: <197010.c1286416302@nixpkgs.nixlore.dev>
In-Reply-To: <197010@nixpkgs.nixlore.dev>
References: <197010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197010#issuecomment-1286416302
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also verified that this does not appear to break applications which uses `qtquickcompiler` to ahead-of-time compile their QML, like `qFlipper`.
