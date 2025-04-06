From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Syncthing service doesn't delete folders when `overrideFolders = true`, and folder IDs contain a `/`.
Date: Sun, 06 Apr 2025 17:14:45 +0000
Message-ID: <259748.c2781518008@nixpkgs.nixlore.dev>
In-Reply-To: <259748@nixpkgs.nixlore.dev>
References: <259748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259748#issuecomment-2781518008
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still think the "correct" fix right now would be to use the PUT endpoint, which also used by the frontend. We would need to take care of some sanity checks before PUTing the data there though.
