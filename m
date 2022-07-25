From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopass*: build with Go with CL417615
Date: Mon, 25 Jul 2022 07:02:26 +0000
Message-ID: <182784.c1193659652@nixpkgs.nixlore.dev>
In-Reply-To: <182784@nixpkgs.nixlore.dev>
References: <182784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182784#issuecomment-1193659652
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you do this:

- apply the backport here for `gopass`
- apply the backport on `staging` for `go`
- revert the `gopass` backport from this PR on `staging`
