From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: pythonPackages: normalize attribute names, fixes #49691
Date: Sat, 29 Aug 2020 07:52:46 +0000
Message-ID: <96586.c683253069@nixpkgs.nixlore.dev>
In-Reply-To: <96586@nixpkgs.nixlore.dev>
References: <96586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96586#issuecomment-683253069
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also, it's common to prefix with "_" if the package name starts with a number.

maybe we could do `builtins.match` and have a regex check the format, and allow for version suffixes e.g. ( `(_\d+)?`)
