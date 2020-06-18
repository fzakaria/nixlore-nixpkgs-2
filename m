From: "silviogutierrez" <silviogutierrez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wait-for-it: init at unstable-2020-02-05
Date: Thu, 18 Jun 2020 22:40:10 +0000
Message-ID: <89493.c646340375@nixpkgs.nixlore.dev>
In-Reply-To: <89493@nixpkgs.nixlore.dev>
References: <89493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89493#issuecomment-646340375
X-GitHub-Login: silviogutierrez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@balsoft 

Hi there,

Not nitpicking at all! I went off of this random PR and they only had 1 commit, so I figured maybe that was ok: https://github.com/NixOS/nixpkgs/pull/57893

I restructured it as two commits. For posterity, these were the steps to do it cleanly while staying on the branch:

```
git reset --hard origin/master
git checkout origin/wait-for-it -- .
git reset
git add maintainers
git commit -m "maintainers: add silviogutierrez"
git add pkgs
git commit -m "wait-for-it: init at unstable-2020-02-05"
git push -f
```

Addressing your other comments inline. Thanks for the feedback.
