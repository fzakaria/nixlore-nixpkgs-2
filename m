From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-03-16
Date: Fri, 24 Mar 2023 17:22:44 +0000
Message-ID: <221461.c1483158656@nixpkgs.nixlore.dev>
In-Reply-To: <221461@nixpkgs.nixlore.dev>
References: <221461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221461#issuecomment-1483158656
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not a mass failure, but this `qt6.qtwebengine` regression seems suspicious: 
https://hydra.nixos.org/build/213502756
https://hydra.nixos.org/build/213504748
Maintainers: @milahu, @NickCao.  I thought it likely caused by PR #217568 but `enableParallelInstalling = false;` didn't help so I don't really know.
