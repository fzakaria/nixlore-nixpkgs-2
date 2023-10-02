From: "DanielSiepmann" <DanielSiepmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: php82Packages.composer 2.6.4
Date: Mon, 02 Oct 2023 06:21:24 +0000
Message-ID: <258524.c1742453034@nixpkgs.nixlore.dev>
In-Reply-To: <258524@nixpkgs.nixlore.dev>
References: <258524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258524#issuecomment-1742453034
X-GitHub-Login: DanielSiepmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do, the channel status still shows the old commit hash and `nix-channel --update` still resolves to the broken version. While the PR tracker shows a checkmark for nixpkgs-unstable. I guess I need to wait until the build results are cached, from what I understand.

Thanks of course for the awesome improvements by allowing to use composer within builders.
