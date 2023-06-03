From: "esclear" <esclear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaysome: 1.1.5 -> 2.0.0
Date: Sat, 03 Jun 2023 13:49:56 +0000
Message-ID: <235476.r1459425774@nixpkgs.nixlore.dev>
In-Reply-To: <235476@nixpkgs.nixlore.dev>
References: <235476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235476#pullrequestreview-1459425774
X-GitHub-Login: esclear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Okay, as I assumed from the major release, this change is breaking, as the commands were renamed (`next_output` was renamed to `next-output`, `prev_output` to `prev-output`, …).

Also, the group names it generates seem to have changed (`01` instead of `1`, and so on).

It might be desirable to add a short note of that somewhere (alas, I don't think I'm able to add to this PR).

Apart from the changed command names, this is working well for me.

Reviewed-by: esclear <esclear@users.noreply.github.com>
