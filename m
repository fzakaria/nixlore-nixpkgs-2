From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: transmission: systemctl reload transmission fails with Permissioned denied
Date: Sat, 28 Aug 2021 12:20:00 +0000
Message-ID: <135695.c907619030@nixpkgs.nixlore.dev>
In-Reply-To: <135695@nixpkgs.nixlore.dev>
References: <135695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135695#issuecomment-907619030
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bcc32, I've added a commit in https://github.com/NixOS/nixpkgs/pull/96655 proposing to rather remove `InaccessiblePaths=/run/transmission` which was only cosmetic since it's already accessible at `/` due to `RootDirectory=/run/transmission`.
