From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.zstandard: 0.14.1 -> 0.15.0
Date: Wed, 30 Dec 2020 17:06:21 +0000
Message-ID: <107946.r560130037@nixpkgs.nixlore.dev>
In-Reply-To: <107946@nixpkgs.nixlore.dev>
References: <107946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107946#pullrequestreview-560130037
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The package builds fine, but trying to run `./results/mitmproxy/bin/mitmproxy` (one of the packages that depends on `zstandard`) returns the following error:

```
ModuleNotFoundError: No module named 'zstandard.backend_c'
```
Well, but running `./results/python39Packages.mitmproxy/bin/mitmproxy` works fine (python37Packages does not), so approving.

Reviewed-by: thiagokokada <thiagokokada@users.noreply.github.com>
