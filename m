From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freeipa: init at 4.10.1
Date: Tue, 14 Mar 2023 07:25:34 +0000
Message-ID: <207115.c1467527293@nixpkgs.nixlore.dev>
In-Reply-To: <207115@nixpkgs.nixlore.dev>
References: <207115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207115#issuecomment-1467527293
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [freeipa: init at 4.10.1](https://github.com/NixOS/nixpkgs/pull/207115/commits/022b6cfd0d043446674306e59b16a21cfae76576) commit contains unrelated stuff. The NixOS module part should be factored out to a `nixos/freeipa: init` commit and the other package changes squashed into their respective commits.
