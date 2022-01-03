From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nvidia: Fix AMD APU for Prime Sync
Date: Mon, 03 Jan 2022 15:46:01 +0000
Message-ID: <153091.c1004180073@nixpkgs.nixlore.dev>
In-Reply-To: <153091@nixpkgs.nixlore.dev>
References: <153091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153091#issuecomment-1004180073
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cherry-picked the one revision from this branch onto release-21.11 (08370e1e271f6fe00d302bebbe510fe0e2c611ca) and tried it out.  Previously, `glxinfo` reported it was unable to find the glx extension on the display.  Now, it operates properly.  Also, other programs like OpenSCAD which also failed with OpenGL errors before now work.
