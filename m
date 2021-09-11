From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] atkmm, cairomm, glibmm, pangomm: bump and rename
Date: Sat, 11 Sep 2021 19:31:33 +0000
Message-ID: <136893.c917464898@nixpkgs.nixlore.dev>
In-Reply-To: <136893@nixpkgs.nixlore.dev>
References: <136893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136893#issuecomment-917464898
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SuperSandro2000 Are you suggesting I drop the rename commits? Half the point of this PR was making a clearer distinction between ABI versions.

Yeah, I think it is enough to have the latest version and some older version for packages which do not work with the new version. Ideally we would want to get rid of the older versions again and not keep it forever. Also it is unlikely that we have multiple other versions in the future that keep changing.
