From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtmultimedia: restrict libpulseaudio to linux
Date: Tue, 19 Apr 2022 14:42:48 +0000
Message-ID: <169336.c1102741848@nixpkgs.nixlore.dev>
In-Reply-To: <169336@nixpkgs.nixlore.dev>
References: <169336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169336#issuecomment-1102741848
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did spend a bit of time making libpulseaudio build on darwin. The results are on a branch: https://github.com/NixOS/nixpkgs/compare/master...thefloweringash:libpulseaudio-darwin?expand=1

I haven't done the work required to make sure these changes are sound or send them upstream, but hopefully they're a useful starting point for someone interested in making libpulseaudio build on darwin.
