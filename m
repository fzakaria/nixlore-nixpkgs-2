From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octoprint: fix tomli build issue with black
Date: Sat, 16 Apr 2022 11:50:24 +0000
Message-ID: <167718.rc851619804@nixpkgs.nixlore.dev>
In-Reply-To: <167718.rc849737051@nixpkgs.nixlore.dev>
References: <167718@nixpkgs.nixlore.dev> <167718.rc849737051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167718#discussion_r851619804
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/octoprint/default.nix b/pkgs/applications/misc/octoprint/default.nix
> @@ -249,6 +255,8 @@ let
>                  "test_cookies.py"
>                  # requires network
>                  "test_worker.py"
> +                # fails on aarch64
> +                "test_server_events.py"

Great! Then I'll close this for now. I want to give the maintainers of octoprint (@abbradar, @gebner, @WhittlesJr) some time to review the update to the release candidate (#165328). Please remind me some time after Monday if nobody has responded.
