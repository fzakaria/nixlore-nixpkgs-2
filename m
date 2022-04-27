From: "redbaron" <redbaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boost: cross compile from x86_64-darwin to aarch64-darwin is broken
Date: Wed, 27 Apr 2022 12:19:30 +0000
Message-ID: <127345.c1110932044@nixpkgs.nixlore.dev>
In-Reply-To: <127345@nixpkgs.nixlore.dev>
References: <127345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127345#issuecomment-1110932044
X-GitHub-Login: redbaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like b2 doesn't pass arch flag: https://github.com/bfgroup/b2/issues/136
