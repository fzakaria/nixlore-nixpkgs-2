From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] modern-cpp-kafka: init at 2023.03.07
Date: Mon, 28 Aug 2023 19:01:27 +0000
Message-ID: <251825.c1696218717@nixpkgs.nixlore.dev>
In-Reply-To: <251825@nixpkgs.nixlore.dev>
References: <251825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251825#issuecomment-1696218717
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few things are still left.

 * The commit message ( and PR title) is still named "kakfa" instead of "kafka".

From here it gets pedantic, but we want to keep the commit history in a good quality:
 *  The commit message of the maintainership commit does not fit. You can find other good examples in the history of that file: https://github.com/NixOS/nixpkgs/commits/master/maintainers/maintainer-list.nix
 * Therefore, the maintainership commit should be separate from any packages and you can just directly write it into the package commit itself.
 
 After that it should be good to go.
