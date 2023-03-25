From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-03-16
Date: Sat, 25 Mar 2023 02:13:53 +0000
Message-ID: <221461.c1483682392@nixpkgs.nixlore.dev>
In-Reply-To: <221461@nixpkgs.nixlore.dev>
References: <221461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221461#issuecomment-1483682392
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's not a mass failure, but this `qt6.qtwebengine` regression seems suspicious: https://hydra.nixos.org/build/213502756 https://hydra.nixos.org/build/213504748 Maintainers: @milahu, @NickCao. I thought it likely caused by PR #217568 but `enableParallelInstalling = false;` didn't help so I don't really know.

Actually it's the ffmpeg bump: `QtWebEngine will not be built: Unmodified ffmpeg >= 5.0 is not supported.`

Pinned in https://github.com/NixOS/nixpkgs/pull/222988
