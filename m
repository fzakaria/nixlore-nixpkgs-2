From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-c: Fix cargoSha256
Date: Mon, 17 May 2021 12:48:31 +0000
Message-ID: <123348.r660924779@nixpkgs.nixlore.dev>
In-Reply-To: <123348@nixpkgs.nixlore.dev>
References: <123348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123348#pullrequestreview-660924779
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It looks like this really cause a lot of rebuilds now (via `rav1e -> libheif -> ...`) so this actually needs to target staging. In that case: Would you mind updating the version as well?: https://github.com/lu-zero/cargo-c/releases/tag/v0.8.1 (I can also take care of it if necessary)
