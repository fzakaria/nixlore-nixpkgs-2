From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manim: fix build failure due to failing tests
Date: Fri, 19 Aug 2022 17:55:03 +0000
Message-ID: <187315.rc950439901@nixpkgs.nixlore.dev>
In-Reply-To: <187315.patch.40cefe1733f9@nixpkgs.nixlore.dev>
References: <187315@nixpkgs.nixlore.dev> <187315.patch.40cefe1733f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187315#discussion_r950439901
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/manim/failing_tests.nix b/pkgs/applications/video/manim/failing_tests.nix
> @@ -65,6 +65,8 @@
>  # E           Max relative difference: 255.
>  [
>    "test_Text2Color"
> +  "test_PointCloudDot"
> +  "test_Torus"

Just to be sure: are they failing with the message like above?
