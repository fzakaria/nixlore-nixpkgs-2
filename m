From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KeePassXC 2.6.6 crashes when opening file chooser (no GSettings schemas)
Date: Thu, 10 Mar 2022 14:12:30 +0000
Message-ID: <163482.c1064106070@nixpkgs.nixlore.dev>
In-Reply-To: <163482@nixpkgs.nixlore.dev>
References: <163482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163482#issuecomment-1064106070
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like similar issues have been resolved by adding `wrapGAppsHook` https://github.com/NixOS/nixpkgs/pull/159331/files
