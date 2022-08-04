From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-22.05] thunderbird*-102: init at 102.0
Date: Thu, 04 Aug 2022 08:18:23 +0000
Message-ID: <179982.c1204923331@nixpkgs.nixlore.dev>
In-Reply-To: <179982@nixpkgs.nixlore.dev>
References: <179982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179982#issuecomment-1204923331
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~91 might get rebuilt because of the `.override` addition, same as in our master commit.  I'd keep that for consistency, as it looks good to me.~~  EDIT: no, it isn't added, I got confused by the diff rendering.  Anyway, 91 is **not** rebuilt when testing this against current `release-22.05`.

I also added the minor updates in 102.0.x
