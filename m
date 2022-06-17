From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] RStudio: 1.4.1717 -> 2022.02.3+492
Date: Fri, 17 Jun 2022 14:17:09 +0000
Message-ID: <177021.c1158917352@nixpkgs.nixlore.dev>
In-Reply-To: <177021@nixpkgs.nixlore.dev>
References: <177021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177021#issuecomment-1158917352
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MrTarantoga Sorry I didn't answer your question earlier. See https://nixos.org/manual/nixpkgs/stable/#submitting-changes-stable-release-branches. You can create a regular merge request onto `release-22.05` and cherry-pick the commit.

But I'm not sure this should be backported since this is a big version change. Are you sure there are no breaking changes in RStudio between these two versions? And, is RStudio broken on 22.05? (If not I believe it's better not to backport.)
