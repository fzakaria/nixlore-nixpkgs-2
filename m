From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.dde-daemon: init at 5.14.122
Date: Sun, 26 Feb 2023 02:13:57 +0000
Message-ID: <217806.r1314600229@nixpkgs.nixlore.dev>
In-Reply-To: <217806@nixpkgs.nixlore.dev>
References: <217806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217806#pullrequestreview-1314600229
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package just requires really heavy patching, hopefully we can improve the situation upstream. Even in case they don't want to conform to standards like XDG, at least they can factor out the hardcoded paths into a common package, to ease patching.
