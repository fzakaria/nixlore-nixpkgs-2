From: "kidonng" <kidonng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-fallback-paths seems out of date
Date: Fri, 18 Jun 2021 14:08:13 +0000
Message-ID: <127357.c864065850@nixpkgs.nixlore.dev>
In-Reply-To: <127357@nixpkgs.nixlore.dev>
References: <127357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127357#issuecomment-864065850
X-GitHub-Login: kidonng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Oh, I forgot `nix upgrade-nix` updates to the latest *stable* version. Closing.~~

EDIT: Hmm, I'm still confused. It [pulls the file from `master`](https://github.com/NixOS/nix/blob/e6150de90d8db101209fc6363f5f7696ee8192c4/src/nix/upgrade-nix.cc#L15), and https://nixos.org/download.html also shows the current version as 2.3.12. So looks like 2.3.12 is indeed the correct version. Reopening.
