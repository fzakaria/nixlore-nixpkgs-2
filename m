From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulseaudio-dlna: unstable-2017-11-01 -> unstable-2019-02-09
Date: Fri, 16 Apr 2021 16:30:03 +0000
Message-ID: <119469.rc614973718@nixpkgs.nixlore.dev>
In-Reply-To: <119469.patch.658f02b5ca10@nixpkgs.nixlore.dev>
References: <119469@nixpkgs.nixlore.dev> <119469.patch.658f02b5ca10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119469#discussion_r614973718
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pulseaudio-dlna/default.nix b/pkgs/applications/audio/pulseaudio-dlna/default.nix
> @@ -1,37 +1,57 @@
> [...]
>  
> -  propagatedBuildInputs = with pythonPackages; [
> -    dbus-python docopt requests setproctitle protobuf psutil futures
> -    chardet notify2 netifaces pyroute2 pygobject2 lxml setuptools ]
> -    ++ [ zeroconf ]
> +  propagatedBuildInputs = [
> +    chardet
> +    dbus-python

```
ERROR: No matching distribution found for dbus-python>=1.0.0
```

We have 1.2.X https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/dbus/default.nix#L6
