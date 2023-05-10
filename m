From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: Build with ruby_3_0
Date: Wed, 10 May 2023 06:57:09 +0000
Message-ID: <230893.rc1189436935@nixpkgs.nixlore.dev>
In-Reply-To: <230893.rc1189277068@nixpkgs.nixlore.dev>
References: <230893@nixpkgs.nixlore.dev> <230893.rc1189277068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230893#discussion_r1189436935
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitlab/default.nix b/pkgs/applications/version-management/gitlab/default.nix
> @@ -18,7 +18,7 @@ let
>    rubyEnv = bundlerEnv rec {
>      name = "gitlab-env-${version}";
>      # GitLab doesn't support Ruby 3 https://gitlab.com/groups/gitlab-org/-/epics/5149

oh, good point :D
