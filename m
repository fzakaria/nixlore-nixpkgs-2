From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] new-lg4ff: init at 0.3.3
Date: Wed, 01 Jun 2022 21:08:54 +0000
Message-ID: <174956.c1144138624@nixpkgs.nixlore.dev>
In-Reply-To: <174956@nixpkgs.nixlore.dev>
References: <174956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174956#issuecomment-1144138624
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The module doesn't respect the enable option. There's a mkIf missing. 
Found out by trying to recompile my aarch64 system with master, would be bad if this hits the channels😬
