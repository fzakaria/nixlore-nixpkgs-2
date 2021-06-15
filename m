From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux-testing: update to latest 5.13-rc6
Date: Tue, 15 Jun 2021 07:01:40 +0000
Message-ID: <125082.rc651503595@nixpkgs.nixlore.dev>
In-Reply-To: <125082.rc651107752@nixpkgs.nixlore.dev>
References: <125082@nixpkgs.nixlore.dev> <125082.rc651107752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125082#discussion_r651503595
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-testing.nix b/pkgs/os-specific/linux/kernel/linux-testing.nix
> @@ -3,15 +3,15 @@
> [...]
>  
>    # modDirVersion needs to be x.y.z, will always add .0
>    modDirVersion = if (modDirVersionArg == null) then builtins.replaceStrings ["-"] [".0-"] version else modDirVersionArg;
>  
>    src = fetchurl {
>      url = "https://git.kernel.org/torvalds/t/linux-${version}.tar.gz";
> -    sha256 = "0w0zk2byimdbcvn8myqaq0ab6lyd43493fnkv9a1407dimpxb03d";
> +    sha256 = "sha256-PunFd6tOsmrsPItp2QX4TEVxHnvvi1BMSwWio/DTlMU=";

I think it's OK:
```
$ grep -ri "sha256-" | wc -l
3503
```
