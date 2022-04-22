From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libroadrunner: init at 2.2.0
Date: Fri, 22 Apr 2022 09:06:05 +0000
Message-ID: <167701.rc855956151@nixpkgs.nixlore.dev>
In-Reply-To: <167701.patch.5844929ea309@nixpkgs.nixlore.dev>
References: <167701@nixpkgs.nixlore.dev> <167701.patch.5844929ea309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167701#discussion_r855956151
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libroadrunner/0001-Change-numpy-version.patch b/pkgs/development/libraries/libroadrunner/0001-Change-numpy-version.patch
> @@ -0,0 +1,20 @@
> [...]
> +diff --git a/requirements.txt b/requirements.txt
> +index d1ed32c45..835ae56ed 100644
> +--- a/requirements.txt
> ++++ b/requirements.txt
> +@@ -1,2 +1 @@
> +-numpy>=1.22.0;python_version>"3.7"
> +-numpy>=1.21.0;python_version<="3.7"
> ++numpy>=1.21.0;python_version<="3.9"

Please use subsituteInPlace. Patches easily stop applying when upstream updates something close to the patch.
