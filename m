From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] duckdb: 0.8.1 -> 0.9.0
Date: Sun, 01 Oct 2023 11:15:31 +0000
Message-ID: <257452.c1742047065@nixpkgs.nixlore.dev>
In-Reply-To: <257452@nixpkgs.nixlore.dev>
References: <257452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257452#issuecomment-1742047065
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see also PR #258203. The build changed with respect to extensions so this change in its current form is no longer building the built in extensions (or enabling the autoloaded ones). see #258203 for the modified cmake flags required for the built in extensions. that PR adds the hash to the version, which makes it slightly nicer when filing bugs, but most of the other changes in that PR are pretty minor.

also -- might want to disable the autoloading in the python package (it is enabled by default there) as the autoload doesn't respect the builtin extensions and downloads and installs them regardless.
