From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: add platforms
Date: Thu, 21 Jul 2022 02:32:12 +0000
Message-ID: <182294.c1190968531@nixpkgs.nixlore.dev>
In-Reply-To: <182294@nixpkgs.nixlore.dev>
References: <182294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182294#issuecomment-1190968531
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, `ffmpeg` is still being built as a dependency of other derivations

If the target platform isn't in `platforms`, it still gets built if it's a dependency? Could've sworn the platforms list was taken into account in that case, and would require allowing the building of unsupported packages.
