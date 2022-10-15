From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mozlz4a: enable build on Darwin
Date: Sat, 15 Oct 2022 14:17:46 +0000
Message-ID: <196021.c1279754919@nixpkgs.nixlore.dev>
In-Reply-To: <196021@nixpkgs.nixlore.dev>
References: <196021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196021#issuecomment-1279754919
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pshirshov I don't think we'd want to enable that, because in certain cases it makes sense to have multiple commits in one PR, and we don't want to lose that context.

The normal workflow in nixpkgs is to cleanup your history locally where it makes sense (eg. amend commits instead of adding "fixup" commits) and then force push your changes.
