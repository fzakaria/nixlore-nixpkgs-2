From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.rust-lang.rust-analyzer: 0.3.1059 -> 0.3.1426
Date: Thu, 09 Mar 2023 18:02:20 +0000
Message-ID: <216246.c1462524324@nixpkgs.nixlore.dev>
In-Reply-To: <216246@nixpkgs.nixlore.dev>
References: <216246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216246#issuecomment-1462524324
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My concern of global bumps is silently breaking something else. (As `raitobezarius` just pointed out.)
As upstream provides `package-lock.json`, the lockfile doesn't have to be included in nixpkgs, so `buildNpmPackage` can be used here. So dependencies to this package are local. And it is less trouble on next bumps.
