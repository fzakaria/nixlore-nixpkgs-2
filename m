From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] lean: 3.30.0 -> 3.31.0
Date: Fri, 02 Jul 2021 18:32:35 +0000
Message-ID: <129010.r698422780@nixpkgs.nixlore.dev>
In-Reply-To: <129010@nixpkgs.nixlore.dev>
References: <129010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129010#pullrequestreview-698422780
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

https://github.com/leanprover-community/lean/blob/master/doc/changes.md#3310c-29-june-2021 lists backward incompatible changes like removing `lazy_list`. I'm not familiar with lean, but this looks unfit for a backport to stable.
