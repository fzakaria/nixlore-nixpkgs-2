From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Plasma 5.26.0, KDE Frameworks 5.99
Date: Tue, 11 Oct 2022 15:34:54 +0000
Message-ID: <191357.c1274892039@nixpkgs.nixlore.dev>
In-Reply-To: <191357@nixpkgs.nixlore.dev>
References: <191357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191357#issuecomment-1274892039
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't see a proper way to override stdenv just for `kwin`. It seems to be inherited from way above in the call chain.
