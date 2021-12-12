From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-with-system-extensions: WIP
Date: Sun, 12 Dec 2021 06:20:00 +0000
Message-ID: <148235.c991842056@nixpkgs.nixlore.dev>
In-Reply-To: <148235@nixpkgs.nixlore.dev>
References: <148235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148235#issuecomment-991842056
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pasqui23 / @mohe2015 : Exactly, it allows both and that is the exact reason why I think it would be the best approach if we find a way solve the above mentioned size issue (it might even be deemed quite acceptable without solving this issue given what it brings to the table).

However, I think I tried too early to attempt fixing this size issue and it just lead to unwarranted complexities. These are apparently getting in the way of showcasing this new approach.

When I have some more spare time, I think I will just open separate cleaner non-draft PR with the simpler  `vscode` derivation `extraBuiltInExtensions` approach described above and go with it as a first step. If this new PR is merged, it will provide people with an opportunity of experimenting with the approach and might just make the point (the remaining size issue) of the current issue more tangible and might lead more people contributing ideas how to fix / workaround it.
