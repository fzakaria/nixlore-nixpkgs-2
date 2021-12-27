From: "mikroskeem" <mikroskeem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add/fix darwin support for various virt-manager dependencies
Date: Mon, 27 Dec 2021 16:45:37 +0000
Message-ID: <152348.c1001651280@nixpkgs.nixlore.dev>
In-Reply-To: <152348@nixpkgs.nixlore.dev>
References: <152348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152348#issuecomment-1001651280
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All actions have consequences, this PR won't avoid them either. Will add additional fixes reported by `nixpkgs-review pr 152348`.

Right now I'm seeing gtkd -> libgda -> gcc6, which is not going to work out.
