From: "endocrimes" <endocrimes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/boot: Specify the type for tmpfs mounts
Date: Wed, 13 Jan 2021 01:35:30 +0000
Message-ID: <108860.c759145285@nixpkgs.nixlore.dev>
In-Reply-To: <108860@nixpkgs.nixlore.dev>
References: <108860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108860#issuecomment-759145285
X-GitHub-Login: endocrimes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@floki sure - @ajs124 if your override gets reduced to just the mount options and you add a comment explaining the override behavior then I'd go for that over this PR.

Tracking systemd defaults automatically is the better behavior IMO.
