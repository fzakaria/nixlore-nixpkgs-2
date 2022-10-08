From: "brendanreis" <brendanreis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exact-audio-copy: init at 1.6.0
Date: Sat, 08 Oct 2022 03:17:35 +0000
Message-ID: <194019.rc990580449@nixpkgs.nixlore.dev>
In-Reply-To: <194019.rc989949084@nixpkgs.nixlore.dev>
References: <194019@nixpkgs.nixlore.dev> <194019.rc989949084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194019#discussion_r990580449
X-GitHub-Login: brendanreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/exact-audio-copy/default.nix b/pkgs/applications/audio/exact-audio-copy/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +    categories = [ "Audio" "AudioVideo" ];
> +    icon = "${patched_eac}/eac.ico.128.png";
> +  };
> +in
> +symlinkJoin {
> +  inherit pname;
> +  name = pname;
> +  inherit version;

Is there any tooling available for nix to more easily detect these kinds of mistakes that you're aware of? Or can you only be vigilant?
