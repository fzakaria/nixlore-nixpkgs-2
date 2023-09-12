From: "matthias-t" <matthias-t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Albert not running natively on wayland
Date: Tue, 12 Sep 2023 21:10:11 +0000
Message-ID: <246841.c1716445748@nixpkgs.nixlore.dev>
In-Reply-To: <246841@nixpkgs.nixlore.dev>
References: <246841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246841#issuecomment-1716445748
X-GitHub-Login: matthias-t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for trying to reproduce. Then `qt6.qtwayland` might be a necessary but insufficient condition for albert to work. For me, the error appears even with `qt6.qtwayland` in `environment.systemPackages`.
