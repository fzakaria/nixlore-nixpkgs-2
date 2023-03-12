From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dxvk: fix DLL override setup
Date: Sun, 12 Mar 2023 17:48:59 +0000
Message-ID: <220824.c1465258204@nixpkgs.nixlore.dev>
In-Reply-To: <220824@nixpkgs.nixlore.dev>
References: <220824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220824#issuecomment-1465258204
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the patch and review. The latest commits (including the one fixing the shellcheck warnings) LGTM.

Regarding possible NixOS tests, I assume the triangle demo could be built and exposed as a separate output, which the test could access via `pkgsCross`.
