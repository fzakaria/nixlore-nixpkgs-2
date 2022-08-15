From: "tomhoule" <tomhoule@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] backblaze-b2: 3.2.0 -> 3.5.0
Date: Mon, 15 Aug 2022 05:59:14 +0000
Message-ID: <186684.rc945442956@nixpkgs.nixlore.dev>
In-Reply-To: <186684.rc945316037@nixpkgs.nixlore.dev>
References: <186684@nixpkgs.nixlore.dev> <186684.rc945316037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186684#discussion_r945442956
X-GitHub-Login: tomhoule
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/backblaze-b2/default.nix b/pkgs/development/tools/backblaze-b2/default.nix
> @@ -39,6 +41,12 @@ python3Packages.buildPythonApplication rec {
>      "test_copy_file_by_id"
>      "test_integration"
>      "test_get_account_info"
> +    "test_passing_api_parameters"

That makes sense, thanks for the tip. That indeed helped with this test, and I was even able to remove a few tests from the list of disabled tests. I just pushed the improved commit.
