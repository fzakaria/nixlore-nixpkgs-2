From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: strictDeps breaks libs in checkInputs
Date: Tue, 29 Mar 2022 20:29:38 +0000
Message-ID: <161570.c1082343777@nixpkgs.nixlore.dev>
In-Reply-To: <161570@nixpkgs.nixlore.dev>
References: <161570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161570#issuecomment-1082343777
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  It's quite some work, updating all Python expressions, but it is fairly simple

Since all current checkInputs are actually checkNativeBuildInputs, a "simple" sed on all files in nixpkgs probably works.
