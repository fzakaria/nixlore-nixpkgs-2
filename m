From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnumake: use sh instead of /bin/sh by default
Date: Fri, 03 Dec 2021 08:15:11 +0000
Message-ID: <120501.c985303150@nixpkgs.nixlore.dev>
In-Reply-To: <120501@nixpkgs.nixlore.dev>
References: <120501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120501#issuecomment-985303150
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure it's due to this patch? The patch actually should make gnumake use `sh`, but the error shows `/bin/sh`, which is different.
