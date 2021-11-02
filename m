From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tenacity: init at 0.0.1
Date: Tue, 02 Nov 2021 11:13:13 +0000
Message-ID: <144078.rc740955287@nixpkgs.nixlore.dev>
In-Reply-To: <144078.rc740140620@nixpkgs.nixlore.dev>
References: <144078@nixpkgs.nixlore.dev> <144078.rc740140620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144078#discussion_r740955287
X-GitHub-Login: lheckemann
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

Sure, thanks for the highlight :) not sure how actively I'll be able to contribute but I'm happy to get pings for whatever might be up with the package.
