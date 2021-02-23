From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trafficserver: init at 9.0.0
Date: Tue, 23 Feb 2021 10:58:36 +0000
Message-ID: <114090.rc580941782@nixpkgs.nixlore.dev>
In-Reply-To: <114090.patch.c24218cdeb97@nixpkgs.nixlore.dev>
References: <114090@nixpkgs.nixlore.dev> <114090.patch.c24218cdeb97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114090#discussion_r580941782
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/trafficserver/default.nix b/pkgs/servers/trafficserver/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Traffic Server";
> +    homepage = "https://trafficserver.apache.org";
> +    license = with licenses; [ asl20 gpl2Only ];
> +    maintainers = with maintainers; [
> +      joaquinito2051

Is this your maintainer name? Maybe you should change it to be similar to your GitHub name. If not please do not add other people as maintainers to packages.
