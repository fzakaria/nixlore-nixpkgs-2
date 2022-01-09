From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: Fix the build in non-root sandboxes
Date: Sun, 09 Jan 2022 20:47:52 +0000
Message-ID: <144398.c1008409884@nixpkgs.nixlore.dev>
In-Reply-To: <144398@nixpkgs.nixlore.dev>
References: <144398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144398#issuecomment-1008409884
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same needs to be applied to go 1.17 and we should target staging because this change is not very important and does not need to trigger so many rebuilds on master.
