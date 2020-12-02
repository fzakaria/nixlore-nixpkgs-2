From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mne-python: init at 0.21.2
Date: Wed, 02 Dec 2020 01:08:14 +0000
Message-ID: <105611.rc533827591@nixpkgs.nixlore.dev>
In-Reply-To: <105611.rc533826185@nixpkgs.nixlore.dev>
References: <105611@nixpkgs.nixlore.dev> <105611.rc533826185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105611#discussion_r533827591
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mne-python/default.nix b/pkgs/development/python-modules/mne-python/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +  preCheck = ''
> +    export HOME=$TMP
> +    export MNE_SKIP_TESTING_DATASET_TESTS=true
> +    export MNE_SKIP_NETWORK_TESTS=1
> +  '';
> +
> +  pythonImportsCheck = [
> +    "mne"

Oh indeed, thanks. Pushed.
