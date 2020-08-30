From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.django_3: init at 3
Date: Sun, 30 Aug 2020 18:46:30 +0000
Message-ID: <96604.c683455741@nixpkgs.nixlore.dev>
In-Reply-To: <96604@nixpkgs.nixlore.dev>
References: <96604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96604#issuecomment-683455741
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there's a lot of packages with similar breakages:
```
  ERROR: Could not find a version that satisfies the requirement Django<3.1,>=1.11 (from django-mailman3==1.3.4) (from versions: none)
  ERROR: No matching distribution found for Django<3.1,>=1.11 (from django-mailman3==1.3.4)
```
