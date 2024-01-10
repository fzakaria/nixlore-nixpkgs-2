From: "kolloch" <kolloch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: bazel-watcher
Date: Wed, 10 Jan 2024 16:51:49 +0000
Message-ID: <253706.c1885228023@nixpkgs.nixlore.dev>
In-Reply-To: <253706@nixpkgs.nixlore.dev>
References: <253706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253706#issuecomment-1885228023
X-GitHub-Login: kolloch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `fetchAttrs.sha256` makes it hard to bisect since it will "hide" all fetch affecting changes behind that cached results. Long live fixed output derivations!
