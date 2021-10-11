From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ActivityWatch
Date: Mon, 11 Oct 2021 21:24:30 +0000
Message-ID: <97379.c940453686@nixpkgs.nixlore.dev>
In-Reply-To: <97379@nixpkgs.nixlore.dev>
References: <97379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97379#issuecomment-940453686
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@skogsbrus It might even be possible to package the Rust server using the `RUSTC_BOOTSTRAP = 1` hack. Another concern is the webui, which will require replacing `npmlock2nix` by something to avoid IFD, which is not allowed in Nixpkgs either.
