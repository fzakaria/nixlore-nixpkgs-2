From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.03] Nautilus unable to open GVFS paths
Date: Mon, 13 Jul 2020 16:40:54 +0000
Message-ID: <89542.c657666645@nixpkgs.nixlore.dev>
In-Reply-To: <89542@nixpkgs.nixlore.dev>
References: <89542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89542#issuecomment-657666645
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just adding `gvfs` to nautilus’s `buildInputs` should fix it.
