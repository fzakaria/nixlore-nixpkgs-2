From: "matklad" <matklad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] write-qt-apps-hook.sh: use make-binary-wrapper for significant speedups
Date: Wed, 12 Apr 2023 11:25:36 +0000
Message-ID: <225881.c1505104850@nixpkgs.nixlore.dev>
In-Reply-To: <225881@nixpkgs.nixlore.dev>
References: <225881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225881#issuecomment-1505104850
X-GitHub-Login: matklad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can I change the base branch to `staging` in GitHub UI? Or is it better to close this PR and open the new one? This indeed should target staging, as it rebuilds every QT app.

EDIT: ah, that's explained in the manual, retargeted
