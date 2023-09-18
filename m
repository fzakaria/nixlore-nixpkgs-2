From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kustomize_4: init at 4.5.7
Date: Mon, 18 Sep 2023 01:03:58 +0000
Message-ID: <255225.c1722631974@nixpkgs.nixlore.dev>
In-Reply-To: <255225@nixpkgs.nixlore.dev>
References: <255225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255225#issuecomment-1722631974
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First line of your commit message should be "kustomize_4: init at 4.5.7" (see https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions).

It's not just stylistic, the CI runs on whatever package name is specified in the commit message so it hasn't tried building your new package :-)

Manual run for now: @ofborg build kustomize_4
