From: "InternetUnexplorer" <InternetUnexplorer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages_zen.kernel: fails to build since update to 5.18.0-zen1
Date: Sat, 04 Jun 2022 06:12:05 +0000
Message-ID: <175879.c1146546855@nixpkgs.nixlore.dev>
In-Reply-To: <175879@nixpkgs.nixlore.dev>
References: <175879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175879#issuecomment-1146546855
X-GitHub-Login: InternetUnexplorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finally got around to testing this and opened a PR: #176194 :). I'm personally in favor of cherry-picking https://github.com/NixOS/nixpkgs/pull/175433/commits/fea73bfd63669e0a22d240e89bb7b451f1888157, though.
