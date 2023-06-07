From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-network not active in stage2 when `boot.initrd.network.flushBeforeStage2 = false`
Date: Wed, 07 Jun 2023 02:36:24 +0000
Message-ID: <236146.c1579777080@nixpkgs.nixlore.dev>
In-Reply-To: <236146@nixpkgs.nixlore.dev>
References: <236146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236146#issuecomment-1579777080
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oddlama btw I only asked you to add `boot.initrd.network.flushBeforeStage2 = false;` to make sure you were testing another thing I wanted tested :)

The solution to this issue appears to be adding those `before` and `conflicts` bits, which I will open a PR for.
