From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: try to move headers around only when --host/--target differ
Date: Sun, 12 Feb 2023 13:39:12 +0000
Message-ID: <215989.c1427036180@nixpkgs.nixlore.dev>
In-Reply-To: <215989@nixpkgs.nixlore.dev>
References: <215989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215989#issuecomment-1427036180
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm this diff fixes the build failure of `pkgsMusl.pkgsStatic.buildPackages.binutils.bintools`
