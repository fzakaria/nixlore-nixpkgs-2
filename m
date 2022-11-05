From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tokodon: init at 22.11.2
Date: Sat, 05 Nov 2022 09:21:36 +0000
Message-ID: <170466.c1304453306@nixpkgs.nixlore.dev>
In-Reply-To: <170466@nixpkgs.nixlore.dev>
References: <170466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170466#issuecomment-1304453306
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For me it still segfaults with these.

try clearing `~/.cache/KDE/tokodon` (or `~/.config/KDE/tokodon`) if it exists. i found that if i launch Tokodon but do not sign in, the app leaves data there that causes a crash-on-launch for future runs.
