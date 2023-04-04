From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: remove hard-coded `allow-query` config setting
Date: Tue, 04 Apr 2023 06:27:13 +0000
Message-ID: <221108.c1495418793@nixpkgs.nixlore.dev>
In-Reply-To: <221108@nixpkgs.nixlore.dev>
References: <221108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221108#issuecomment-1495418793
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, if you're relying on the behavior on 22.11 - that you can query named from "anywhere" (perhaps without knowing that) - then this will break *silently* when upgrading to 23.05. The only ways to find out are to either go through the git history - like I did - or to diff the configs from before/after the upgrade.

None of that is very nice. If we have such a subtle - yet noticeable - change in behavior, I think it's good to have this documented in the release notes.
