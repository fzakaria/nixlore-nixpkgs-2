From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.cassandra-driver broken
Date: Fri, 26 Jun 2020 15:34:46 +0000
Message-ID: <91570.c650245000@nixpkgs.nixlore.dev>
In-Reply-To: <91570@nixpkgs.nixlore.dev>
References: <91570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91570#issuecomment-650245000
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@turion likely you're pulling from pypi, and upstream removes the tests before uploading the sdist. I would checkout the source from the source repo, and it should be fine.

If you can't, then you'll likely have to disable tests `doCheck = false;`
