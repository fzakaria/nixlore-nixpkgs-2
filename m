From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.torchaudio: init at 2.0.1
Date: Fri, 07 Apr 2023 21:16:42 +0000
Message-ID: <224323.rc1160969068@nixpkgs.nixlore.dev>
In-Reply-To: <224323.rc1160968278@nixpkgs.nixlore.dev>
References: <224323@nixpkgs.nixlore.dev> <224323.rc1160968278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224323#discussion_r1160969068
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchaudio/default.nix b/pkgs/development/python-modules/torchaudio/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "PyTorch audio library";
> +    homepage = "https://pytorch.org/";
> +    changelog = "https://github.com/pytorch/audio/releases/tag/v${version}";
> +    license = licenses.bsd2;
> +    platforms = platforms.unix;
> +    maintainers = with maintainers; [ junjihashimoto ];

Was a copy-paste from torchaudio-bin. We can change, of course.
