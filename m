From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 15.0.2 -> 15.1.0
Date: Sat, 25 Jun 2022 14:08:46 +0000
Message-ID: <178651.c1166295307@nixpkgs.nixlore.dev>
In-Reply-To: <178651@nixpkgs.nixlore.dev>
References: <178651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178651#issuecomment-1166295307
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In [gitlab](https://gitlab.com/gitlab-org/gitlab/-/commit/99c0fac52b10cd9df62bbe785db799352a2d9028) they merged the geo database config into `database.yml.postgresql`. But the installer complains about the only valid keywords being `main` and `ci`. 

```
ERROR: This installation of GitLab uses unsupported database names in 'config/database.yml': geo. The only supported ones are main, ci.
```

I have patched out the geo settings.

Package builds again. Marking as ready to be reviewed.
