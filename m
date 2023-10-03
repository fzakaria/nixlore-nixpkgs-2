From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: SiriKali
Date: Tue, 03 Oct 2023 16:52:10 +0000
Message-ID: <214950.c1745365878@nixpkgs.nixlore.dev>
In-Reply-To: <214950@nixpkgs.nixlore.dev>
References: <214950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214950#issuecomment-1745365878
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kevin-stuart the issue is that `nix-shell` uses the stable channel by default.
You'll need to use the unstable channel. I don't really know what your setup is, so you might need to do some browsing on how to install from unstable. I don't have much experience with using Nix on a non NixOS machine, sorry.
