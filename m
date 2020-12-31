From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pihole-ftl: init at 5.8.1
Date: Thu, 31 Dec 2020 16:13:24 +0000
Message-ID: <108055.rc550522609@nixpkgs.nixlore.dev>
In-Reply-To: <108055.r560510225@nixpkgs.nixlore.dev>
References: <108055@nixpkgs.nixlore.dev> <108055.r560510225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108055#discussion_r550522609
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pihole-ftl/version.patch b/pkgs/tools/networking/pihole-ftl/version.patch
> @@ -0,0 +1,20 @@
> [...]
> + #define VERSION_H
> + 
> +-#define GIT_VERSION "@GIT_VERSION@"
> +-#define GIT_DATE "@GIT_DATE@"
> +-#define GIT_BRANCH "@GIT_BRANCH@"
> +-#define GIT_TAG "@GIT_TAG@"
> +-#define GIT_HASH "@GIT_HASH@"
> ++#define GIT_VERSION "v5.3.4"

Please use substituteInPlace to dynamically set those based on the version variable. Can we supply some flag to set those?
