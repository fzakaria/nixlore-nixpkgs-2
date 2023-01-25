From: "msm-code" <msm-code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsocket: init at 1.4.39
Date: Wed, 25 Jan 2023 11:58:46 +0000
Message-ID: <212339.rc1086549572@nixpkgs.nixlore.dev>
In-Reply-To: <212339.rc1086199234@nixpkgs.nixlore.dev>
References: <212339@nixpkgs.nixlore.dev> <212339.rc1086199234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212339#discussion_r1086549572
X-GitHub-Login: msm-code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/gsocket/default.nix b/pkgs/tools/networking/gsocket/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  dontDisableStatic = true;
> +
> +  meta = with lib; {
> +    description = "Connect like there is no firewall, securely";
> +    homepage = "https://www.gsocket.io";
> +    license = licenses.bsd2;
> +    platforms = platforms.unix;
> +    maintainers = [maintainers.msm];

Ugh, I've formatted everything, than changed this one line and forgot to re-run. Fixed.
