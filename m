From: "stasjok" <stasjok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marksman: init at 2022-12-28
Date: Tue, 27 Dec 2022 09:31:06 +0000
Message-ID: <193682.c1365754874@nixpkgs.nixlore.dev>
In-Reply-To: <193682@nixpkgs.nixlore.dev>
References: <193682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193682#issuecomment-1365754874
X-GitHub-Login: stasjok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Updated to **2022-12-23**.
2. Dropped a patch that prevented running git during build process. Thanks to artempyanykh/marksman#125.

Now the version string reported by `marksman --version` is `1.0.0-2022-12-23` (upstream binaries have version like `1.0.0-662682b`). `1.0.0` is still hard-coded here: https://github.com/artempyanykh/marksman/blob/662682b9d5fc163ed4be3ce0dba54febd6258bf3/Marksman/Marksman.fsproj#L7

@SuperSandro2000, what do you think if we change a version of the package to `1.0.0-<git tag>` too? I don't think that `1.0.0` has any meaning upstream, it's like a placeholder for version (at least for now).
