From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next 2022-01-12
Date: Thu, 13 Jan 2022 01:47:22 +0000
Message-ID: <154708.c1011654559@nixpkgs.nixlore.dev>
In-Reply-To: <154708@nixpkgs.nixlore.dev>
References: <154708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154708#issuecomment-1011654559
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

meson 0.60 now calls ldconfig in installPhase, causing cross compilations to fail, which is addressed in release 0.61, we should bump to that instead.
