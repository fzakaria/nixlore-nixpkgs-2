From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.05] reaper: use ffmpeg4
Date: Sat, 22 Jul 2023 04:23:32 +0000
Message-ID: <244759.c1646451454@nixpkgs.nixlore.dev>
In-Reply-To: <244759@nixpkgs.nixlore.dev>
References: <244759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244759#issuecomment-1646451454
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

default ffmpeg doesn't provide the required functionality, so this is really a bugfix for video export.
