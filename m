From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add meta.mainProgram to writeCBin, add tests
Date: Wed, 26 Jul 2023 15:44:44 +0000
Message-ID: <245524.c1652078772@nixpkgs.nixlore.dev>
In-Reply-To: <245524@nixpkgs.nixlore.dev>
References: <245524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245524#issuecomment-1652078772
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would be nice if edge cases like https://github.com/NixOS/nixpkgs/pull/234072#issuecomment-1563557992 were also tested, since `lib.getExe` already falls back to parsing `name`
