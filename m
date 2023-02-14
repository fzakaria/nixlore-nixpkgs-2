From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] alembic: Fix install destinations
Date: Tue, 14 Feb 2023 23:26:26 +0000
Message-ID: <215528.c1430525591@nixpkgs.nixlore.dev>
In-Reply-To: <215528@nixpkgs.nixlore.dev>
References: <215528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215528#issuecomment-1430525591
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidak

> Can you add the test (testImportedCMakePackage) in a separate commit? The file can later be moved if there is interest.

Yeah, good point, I'll do that.

If you're reviewing this PR atm: Please note that there's a minor correction I've made locally I haven't pushed yet: `propagatedBuildOutputs` needs to contain `"lib"`. The full line should be `propagatedBuildOutputs = [ "lib" ];`.
Apparently I forgot to push that commit earlier. I won't force push right now so that the current check results remain visible.
