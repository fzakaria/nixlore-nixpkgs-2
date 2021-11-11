From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wavefile: init at 1.5
Date: Thu, 11 Nov 2021 20:36:30 +0000
Message-ID: <145156.rc747801317@nixpkgs.nixlore.dev>
In-Reply-To: <145156.patch.5fd4c742d89b@nixpkgs.nixlore.dev>
References: <145156@nixpkgs.nixlore.dev> <145156.patch.5fd4c742d89b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145156#discussion_r747801317
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wavefile/default.nix b/pkgs/development/python-modules/wavefile/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  ];
> +
> +  propagatedBuildInputs = [
> +    numpy
> +  ];
> +
> +  checkInputs = [
> +    pytestCheckHook

Looking at the code it doesn't seem to use `pytest`: https://github.com/vokimon/python-wavefile/blob/python-wavefile-1.5/test/wavefileTest.py

So I think you can remove it.
