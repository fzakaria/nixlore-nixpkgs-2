From: "syboxez" <syboxez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clonehero: 0.23.2.2 -> 1.0.0.4080
Date: Mon, 01 May 2023 18:59:57 +0000
Message-ID: <229321.c1530077679@nixpkgs.nixlore.dev>
In-Reply-To: <229321@nixpkgs.nixlore.dev>
References: <229321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229321#issuecomment-1530077679
X-GitHub-Login: syboxez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if symlinking the directory is an option, but that should result in no breaking changes, assuming that ~/.clonehero doesn't already exist.

Alternatively, we could have a wrapper that prioritizes the upstream location over the old location. (Just by checking if \~/.clonehero exists, then checking if "\~/.config/unity3d/srylain Inc_/Clone Hero" exists, then if niether exist, use ~/.clonehero)
