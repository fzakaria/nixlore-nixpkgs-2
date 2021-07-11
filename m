From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchNodeModules: init
Date: Sun, 11 Jul 2021 08:50:37 +0000
Message-ID: <128749.c877764455@nixpkgs.nixlore.dev>
In-Reply-To: <128749@nixpkgs.nixlore.dev>
References: <128749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128749#issuecomment-877764455
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To add another data sample. Peertubes yarn.lock file is 8000 lines. This is a huge amount for a single package even without the full dependency tree. I think this fetcher here is the only sane approach for nixpkgs.
