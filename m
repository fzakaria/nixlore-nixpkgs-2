From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulseaudio-dlna: unstable-2017-11-01 -> unstable-2019-02-09
Date: Fri, 16 Apr 2021 17:02:36 +0000
Message-ID: <119469.rc614998847@nixpkgs.nixlore.dev>
In-Reply-To: <119469.rc614973718@nixpkgs.nixlore.dev>
References: <119469@nixpkgs.nixlore.dev> <119469.rc614973718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119469#discussion_r614998847
X-GitHub-Login: prusnak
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

Yes, not sure what is going on there. That's the reason why this PR is in the draft state.
