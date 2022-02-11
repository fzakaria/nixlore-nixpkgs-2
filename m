From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aardvark-dns, netavark: init
Date: Fri, 11 Feb 2022 02:36:31 +0000
Message-ID: <156800.c1035803395@nixpkgs.nixlore.dev>
In-Reply-To: <156800@nixpkgs.nixlore.dev>
References: <156800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156800#issuecomment-1035803395
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems we need to hack around `build.rs` scripts / `vergen` crate to set the version, etc otherwise the build fails.

Looks like `youki` https://github.com/NixOS/nixpkgs/pull/156799 has the same issue.
