From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: 8.3.0 -> 8.4.0
Date: Fri, 13 Oct 2023 09:57:42 +0000
Message-ID: <260378.c1761246397@nixpkgs.nixlore.dev>
In-Reply-To: <260378@nixpkgs.nixlore.dev>
References: <260378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260378#issuecomment-1761246397
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is quite a problem on darwin.  If noone resolves the cascade of breakages by the time Hydra has (darwin?) resources to work on this, I'll revert and take just the patch for now, like on 23.05.  (EDIT: maaaybe a darwin-only revert.)

Some discussion was at https://github.com/NixOS/nixpkgs/pull/257792#issuecomment-1761102956
/cc @NixOS/darwin-maintainers
