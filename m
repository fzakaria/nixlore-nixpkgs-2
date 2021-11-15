From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release: remove mariadb darwin jobs
Date: Mon, 15 Nov 2021 18:13:18 +0000
Message-ID: <146139.c969183561@nixpkgs.nixlore.dev>
In-Reply-To: <146139@nixpkgs.nixlore.dev>
References: <146139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146139#issuecomment-969183561
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All I've been able to find is that `UNIV_DEBUG` shields the definition of the field in the inheriting class. I haven't figured out why this might be defined on Linux but not macOS though. And passing `-DUNIV_DEBUG=1` in the `cmakeFlags` only gets rid of two of the four errors. Are nested cmake invocations not passed the same flags or something?
