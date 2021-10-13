From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome ISO: limit exceeded
Date: Wed, 13 Oct 2021 15:54:05 +0000
Message-ID: <141521.c942444878@nixpkgs.nixlore.dev>
In-Reply-To: <141521@nixpkgs.nixlore.dev>
References: <141521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141521#issuecomment-942444878
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed some low-hanging fruit of `propagatedBuildInputs` in `out` but https://github.com/NixOS/nixpkgs/pull/141533 only reduces the closure size of nautilus from 1.4G to 1.3G.
