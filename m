From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] autoadb: init at unstable-2020-06-01
Date: Tue, 22 Mar 2022 20:05:52 +0000
Message-ID: <165244.rc832578818@nixpkgs.nixlore.dev>
In-Reply-To: <165244.rc832027574@nixpkgs.nixlore.dev>
References: <165244@nixpkgs.nixlore.dev> <165244.rc832027574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165244#discussion_r832578818
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/autoadb/default.nix b/pkgs/misc/autoadb/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  cargoSha256 = "sha256-fmNySuOW+2HKIOIqIv/8W41ZXSmq3hbi+11yZBbhW5Q=";
> +
> +  meta = with lib; {
> +    description = "Execute a command whenever a device is adb-connected ";
> +    homepage = "https://github.com/rom1v/autoadb";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ ];

Seems reasonable. I have added myself to the maintainers list
