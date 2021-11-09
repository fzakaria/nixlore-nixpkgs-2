From: "yuuyins" <yuuyins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stargate-libcds: init at 1.0.0
Date: Tue, 09 Nov 2021 17:40:51 +0000
Message-ID: <145157.rc745858937@nixpkgs.nixlore.dev>
In-Reply-To: <145157.rc745844711@nixpkgs.nixlore.dev>
References: <145157@nixpkgs.nixlore.dev> <145157.rc745844711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145157#discussion_r745858937
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/stargate-libcds/default.nix b/pkgs/development/libraries/stargate-libcds/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "C data structure library";
> +    homepage = "https://github.com/stargateaudio/libcds";
> +    maintainers = with maintainers; [ yuu ];
> +    license = licenses.lgpl3Only;
> +    platforms = platforms.linux;

@figsoda @jonringer do you know why it's not building? in the both https://logs.nix.ci/?attempt_id=ad3f4fff-eb4d-48b3-9304-ce333e1a2883&key=nixos%2Fnixpkgs.145157 and https://logs.nix.ci/?attempt_id=975e7679-0c8b-410c-87bb-76de152e2b9b&key=nixos%2Fnixpkgs.145157 are stuck on Cannot nix-instantiate `libcds.passthru.tests' because:
error: attribute 'tests' in selection path 'libcds.passthru.tests' not found
