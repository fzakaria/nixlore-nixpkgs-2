From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gccStdenv on Darwin broken (locally?)
Date: Mon, 24 Jul 2023 21:10:34 +0000
Message-ID: <245167.c1648617367@nixpkgs.nixlore.dev>
In-Reply-To: <245167@nixpkgs.nixlore.dev>
References: <245167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245167#issuecomment-1648617367
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m working on a patch for cc-wrapper to address this issue. It needs to rebuild the stdenv before I can test and confirm the build works for acme-client.
