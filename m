From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/{syncoid,sanoid}: Improve ZFS permission delegation
Date: Mon, 09 Aug 2021 19:41:52 +0000
Message-ID: <131118.c895490264@nixpkgs.nixlore.dev>
In-Reply-To: <131118@nixpkgs.nixlore.dev>
References: <131118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131118#issuecomment-895490264
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> which I'm fairly certain that the syncoid service aren't allowed to read from.

No, it's fine. It sends exactly ONE snapshot and then fails (I've recreated `bpool/backup/myhost` dataset before testing).
