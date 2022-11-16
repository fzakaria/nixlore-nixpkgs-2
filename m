From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv-unwrapped: 0.34.1 -> 0.35.0
Date: Wed, 16 Nov 2022 15:33:47 +0000
Message-ID: <201367.c1317209028@nixpkgs.nixlore.dev>
In-Reply-To: <201367@nixpkgs.nixlore.dev>
References: <201367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201367#issuecomment-1317209028
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not mean the build system change, I mean the feature changes.

MPV has had lots of changes since its last release, some of which are breaking. Stable should not receive breaking changes unless there are very good reasons (i.e. security issues).  
Feature updates on stable, while allowed, are not in any way necessary or required; even for popular packages.

See https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#criteria-for-backporting-changes
