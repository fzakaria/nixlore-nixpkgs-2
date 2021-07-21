From: "urlordjames" <urlordjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mnamer: init at 2.5.3
Date: Wed, 21 Jul 2021 19:52:25 +0000
Message-ID: <130902.rc674282279@nixpkgs.nixlore.dev>
In-Reply-To: <130902.rc673890726@nixpkgs.nixlore.dev>
References: <130902@nixpkgs.nixlore.dev> <130902.rc673890726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130902#discussion_r674282279
X-GitHub-Login: urlordjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mnamer/default.nix b/pkgs/applications/misc/mnamer/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  checkInputs = [ python3Packages.pytestCheckHook ];
> +
> +  # disable test that fail (networking, etc)
> +  disabledTests = [
> +    "network"
> +    "e2e"
> +    "test_utils.py"
> +  ];

added it now, that's why I originally left this PR as a draft
