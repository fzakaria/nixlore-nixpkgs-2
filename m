From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ruby: 2.7.6 -> 2.7.7, 3.0.4 -> 3.0.5, 3.1.2 -> 3.1.3
Date: Thu, 09 Feb 2023 23:25:45 +0000
Message-ID: <215582.c1424972662@nixpkgs.nixlore.dev>
In-Reply-To: <215582@nixpkgs.nixlore.dev>
References: <215582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215582#issuecomment-1424972662
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~I've now realized that changing the revision for `rvm-patchsets` breaks the Ruby 3.0 build. I'll get that sorted out.~
I bumped all Ruby minor versions and made sure the list of patchsets matched current HEAD of the patchset repository for each version.
