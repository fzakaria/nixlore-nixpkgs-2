From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: Fix github account names
Date: Fri, 06 Oct 2023 14:06:57 +0000
Message-ID: <255785.c1750741169@nixpkgs.nixlore.dev>
In-Reply-To: <255785@nixpkgs.nixlore.dev>
References: <255785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255785#issuecomment-1750741169
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That looks like a bug in the fix-maintainers script (it doesn't update a missing github account name, even when a githubId is present). Of course we should have avoided having that broken maintainers list entry in the first place...
