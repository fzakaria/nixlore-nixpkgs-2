From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 1.14.5 -> 1.14.6
Date: Fri, 06 Aug 2021 09:55:38 +0000
Message-ID: <132878.c894147357@nixpkgs.nixlore.dev>
In-Reply-To: <132878@nixpkgs.nixlore.dev>
References: <132878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132878#issuecomment-894147357
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gitea will initialise its database when `gitea migrate` is run. Might be worth doing that in the startup script. I can send a PR for this later, but it should only be a one-line change, if you wanted to slip it in this one.
