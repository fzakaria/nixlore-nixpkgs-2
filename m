From: "penguwin" <penguwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextinspace: init at 1.0.2
Date: Tue, 20 Oct 2020 14:34:38 +0000
Message-ID: <101102.rc508562775@nixpkgs.nixlore.dev>
In-Reply-To: <101102.rc508532422@nixpkgs.nixlore.dev>
References: <101102@nixpkgs.nixlore.dev> <101102.rc508532422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101102#discussion_r508562775
X-GitHub-Login: penguwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/nextinspace/default.nix b/pkgs/applications/science/misc/nextinspace/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  version = "1.0.2";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0wrvdwpxwf9aq4mq377mmdlhbgy2ngzf58frp71jdbsipkhb2kcf";
> +  };
> +
> +  pythonPath = with pythonPackages; [

Thanks!
