From: "implr" <implr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockroachdb: 20.1.8 -> {20.1.17, 20.2.14, 21.1.7}
Date: Sun, 22 Aug 2021 20:52:53 +0000
Message-ID: <124378.c903328755@nixpkgs.nixlore.dev>
In-Reply-To: <124378@nixpkgs.nixlore.dev>
References: <124378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124378#issuecomment-903328755
X-GitHub-Login: implr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay.
`gopkg.nix` does the old-style buildGoPackage build for 20.1 - the package is unmodified from current master except for the .8 -> .17 bump. The other versions use the same approach as we have for postgres.

Another thing I'd like to do is add support for building the CCL licensed version (requires just changing the make target and some paths), but that can be a separate PR.
