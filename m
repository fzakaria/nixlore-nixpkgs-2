From: "stepcut" <stepcut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] davinci-resolve.beta: init at 17.4.6
Date: Tue, 19 Apr 2022 01:28:28 +0000
Message-ID: <167113.rc852521940@nixpkgs.nixlore.dev>
In-Reply-To: <167113.rc851040039@nixpkgs.nixlore.dev>
References: <167113@nixpkgs.nixlore.dev> <167113.rc851040039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167113#discussion_r852521940
X-GitHub-Login: stepcut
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

In an attempt to make me look wrong, black magic design released the Davinci Resolve 18 beta today. So there is now a beta version available. I am looking forward to trying it since 17 does nothing but crash on startup for me.
