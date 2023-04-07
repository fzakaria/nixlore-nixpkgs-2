From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tracker via steam-fhs
Date: Fri, 07 Apr 2023 10:10:12 +0000
Message-ID: <220688.c1500146745@nixpkgs.nixlore.dev>
In-Reply-To: <220688@nixpkgs.nixlore.dev>
References: <220688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220688#issuecomment-1500146745
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now, I have disabled the tests on `stdenv.isi686` in #218143.

We could probably remove the tracker dependency from GTK on that platform, since file indexing does not make sense inside FHS anyway.
