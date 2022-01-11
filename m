From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jenkins-job-builder: fix build, relax pyyaml version constraint
Date: Tue, 11 Jan 2022 22:18:15 +0000
Message-ID: <154621.rc782567865@nixpkgs.nixlore.dev>
In-Reply-To: <154621.patch.20d9f5d9f3f3@nixpkgs.nixlore.dev>
References: <154621@nixpkgs.nixlore.dev> <154621.patch.20d9f5d9f3f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154621#discussion_r782567865
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jenkins-job-builder/default.nix b/pkgs/development/python-modules/jenkins-job-builder/default.nix
> @@ -17,6 +17,9 @@ buildPythonPackage rec {
>    };
>  
>    postPatch = ''
> +    # relax version constraint

Would help to add the upstream issue. The issue tracker of OpenStack's subprojects is "multiple clicks away".

```suggestion
    # relax version constraint, https://storyboard.openstack.org/#!/story/2009723
```
