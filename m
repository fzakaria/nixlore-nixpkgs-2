From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildLuaPackage: pass propagatedBuildInputs to final derivation
Date: Sun, 03 Jan 2021 13:02:36 +0000
Message-ID: <108311.c753613753@nixpkgs.nixlore.dev>
In-Reply-To: <108311@nixpkgs.nixlore.dev>
References: <108311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108311#issuecomment-753613753
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes that's bad ^^''' 

Completely unrelated but I've noticed neovim 0.5  crashing a lot with luajit 2.1 and `enableGC64 = true;`. I haven't had time to look into it and just disabled enableGC64 since the stacktrace led me to believe it was more a luajit issue.  Do you know if that's a stable setting ?
