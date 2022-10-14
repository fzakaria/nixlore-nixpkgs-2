From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elfutils: Fix Clang build (though not tests)
Date: Fri, 14 Oct 2022 18:46:32 +0000
Message-ID: <195980.c1279345947@nixpkgs.nixlore.dev>
In-Reply-To: <195980@nixpkgs.nixlore.dev>
References: <195980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195980#issuecomment-1279345947
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can just remove the -Werror from the compile flags. Seeing the warnings is fine, we don't want them to break the build though.
