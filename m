From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytest-check-hook.sh: delete pytest bytecode after install
Date: Fri, 01 Oct 2021 19:49:50 +0000
Message-ID: <140179.c932507431@nixpkgs.nixlore.dev>
In-Reply-To: <140179@nixpkgs.nixlore.dev>
References: <140179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140179#issuecomment-932507431
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One of caveats is that hook needs to know exact pytest version (or hook should be tweaked slightly to delete all files that look remotely like pytest files).

I think it makes sense to remove the files regardless of version.
