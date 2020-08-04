From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/88] Staging next
Date: Tue, 04 Aug 2020 09:25:40 +0000
Message-ID: <94296.c668488368@nixpkgs.nixlore.dev>
In-Reply-To: <94296@nixpkgs.nixlore.dev>
References: <94296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94296#issuecomment-668488368
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qtwebkit fails https://hydra.nixos.org/build/124672735
I thought that was deprecated and that applications such as kmail would not depend on it any longer. It seems it's used via messagelib, which I think not necessarily needs qtwebkit.
