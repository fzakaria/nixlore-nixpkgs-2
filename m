From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] concord: init at 2.2.0
Date: Wed, 01 Feb 2023 05:41:22 +0000
Message-ID: <213598.c1411496608@nixpkgs.nixlore.dev>
In-Reply-To: <213598@nixpkgs.nixlore.dev>
References: <213598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213598#issuecomment-1411496608
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please remove the trailing spaces, as requested by the failing check:

https://github.com/NixOS/nixpkgs/actions/runs/4059397569/jobs/6987393496

Also, please squash and reorder your commits such that there exist exactly 2 and in this order:

1. Add yourself to the maintainers list with the subject "maintainers: Add mrtuxa as a maintainer"
2. Create the package and the entry in `all-packages` with the subject "concord: init at 2.2.0"
