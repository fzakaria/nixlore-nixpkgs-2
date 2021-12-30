From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtwayland: declare proper `app_id` for wrapped executables
Date: Thu, 30 Dec 2021 22:26:25 +0000
Message-ID: <150262.c1003200159@nixpkgs.nixlore.dev>
In-Reply-To: <150262@nixpkgs.nixlore.dev>
References: <150262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150262#issuecomment-1003200159
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So your suggestion is to effectively use `unwrapExecutablePath` rather than inlining the implementation as it's done in the current patch?

Seems to be a fine solution for me, should we create a repo for this library in the `NixOS/`-org, then? Also, would be interested in @ttuegel's opinion on this :)
