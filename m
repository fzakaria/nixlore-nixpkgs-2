From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rargs: init at 0.3.0
Date: Fri, 21 Aug 2020 18:13:48 +0000
Message-ID: <95509.r472692097@nixpkgs.nixlore.dev>
In-Reply-To: <95509@nixpkgs.nixlore.dev>
References: <95509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95509#pullrequestreview-472692097
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry, adding a maintainer, and a package addition I consider two different actions.

The commit history should be:
```
maintainers: add pblkt
rargs: init at 0.3.0
```

to do this:
```
git reset HEAD^
git add lib
git commit -m "maintainers: add pblkt"
git add pkgs
git commit -m "rargs: init at 0.3.0"
git push ... ... --force
```
