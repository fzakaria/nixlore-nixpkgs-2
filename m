From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildDotnetModule: fix `projectReferences = [ ... ]`
Date: Sat, 27 May 2023 09:22:00 +0000
Message-ID: <234235.r1447273978@nixpkgs.nixlore.dev>
In-Reply-To: <234235@nixpkgs.nixlore.dev>
References: <234235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234235#pullrequestreview-1447273978
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good, I didn't know about the `pkgs/test` directories.

You can also add a test for basic building of a project using `buildDotnetModule`, more tests is always better.

Reviewed-by: mdarocha <mdarocha@users.noreply.github.com>
