From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: espanso: runtime crash on aarch64-darwin
Date: Sun, 07 Apr 2024 12:12:21 +0000
Message-ID: <247162.c2041450020@nixpkgs.nixlore.dev>
In-Reply-To: <247162@nixpkgs.nixlore.dev>
References: <247162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247162#issuecomment-2041450020
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With more print debugging, it seems to crash right at [this `dispatch_async` call](https://github.com/espanso/espanso/blob/fd21519321d0ab39c070791ef0d3ce4f0c85e93d/espanso-detect/src/mac/native.mm#L39).
