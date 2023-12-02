From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/tsm-client: migrate to freeform settings (RFC42)
Date: Sat, 02 Dec 2023 10:53:00 +0000
Message-ID: <253428.c1837118915@nixpkgs.nixlore.dev>
In-Reply-To: <253428@nixpkgs.nixlore.dev>
References: <253428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253428#issuecomment-1837118915
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased again onto upcoming `nixos-unstable`, as there occured a merge conflict with https://github.com/NixOS/nixpkgs/pull/261702, which also changed one of the two package options into `mkPackageOption`; so "my" commit now only handles the other one.

No changes otherwise.  All tests still pass.
