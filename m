From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tenacity: init at 0.0.1
Date: Mon, 01 Nov 2021 11:25:48 +0000
Message-ID: <144078.rc740140620@nixpkgs.nixlore.dev>
In-Reply-To: <144078.patch.37b409929a1d@nixpkgs.nixlore.dev>
References: <144078@nixpkgs.nixlore.dev> <144078.patch.37b409929a1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144078#discussion_r740140620
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/tenacity/default.nix b/pkgs/applications/audio/tenacity/default.nix
> @@ -0,0 +1,156 @@
> [...]
> +
> +  doCheck = false; # Test fails
> +
> +  meta = with lib; {
> +    description = "Sound editor with graphical UI";
> +    homepage = "https://tenacityaudio.org/";
> +    license = licenses.gpl2Plus;
> +    maintainers = with maintainers; [ irenes ];

I wonder if @lheckemann would want to be a maintainer here (as well as audacity)
