From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] octoprint: freeze deps and fix build
Date: Wed, 24 Jun 2020 21:01:56 +0000
Message-ID: <91417.c649069491@nixpkgs.nixlore.dev>
In-Reply-To: <91417@nixpkgs.nixlore.dev>
References: <91417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91417#issuecomment-649069491
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please avoid merge commits, it's prefered to do:
```
git pull -r origin master
git push .. .. --force
```
over 
```
git pull origin master
git push
```
