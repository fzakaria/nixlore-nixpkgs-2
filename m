From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] davinci-resolve.beta: init at 17.4.6
Date: Fri, 15 Apr 2022 03:49:58 +0000
Message-ID: <167113.rc851040039@nixpkgs.nixlore.dev>
In-Reply-To: <167113.patch.612aa9dc284a@nixpkgs.nixlore.dev>
References: <167113@nixpkgs.nixlore.dev> <167113.patch.612aa9dc284a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167113#discussion_r851040039
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/davinci-resolve/default.nix b/pkgs/applications/video/davinci-resolve/default.nix
> @@ -1,179 +1,37 @@
> [...]
> -    ''
> -  }";
> +  beta = generic {
> +    version = "17.0b10";
> +    pname = "davinci-resolve-beta";
> +    downloadid = "12e3370b90704a3eb632574b67f51425";
> +    referid = "73eca88216ee485a86a44dfd53692c55";
> +    # I cant get past the download error.. still troubleshooting

Keep it up! Im sure youll figure out whats going on
