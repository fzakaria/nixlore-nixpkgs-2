From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cariddi: init at 1.1
Date: Mon, 04 Oct 2021 08:38:36 +0000
Message-ID: <139863.rc721153762@nixpkgs.nixlore.dev>
In-Reply-To: <139863.rc719887029@nixpkgs.nixlore.dev>
References: <139863@nixpkgs.nixlore.dev> <139863.rc719887029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139863#discussion_r721153762
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/cariddi/default.nix b/pkgs/tools/security/cariddi/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  vendorSha256 = "0rmiya517i9s4l9nxzwly5vq8cqhhpq66rc7y4sapyaihx20ai3r";
> +
> +
> +  meta = with lib; {
> +    description = "Crawler for URLs and endpoints";
> +    homepage = "https://github.com/edoardottt/cariddi";
> +    license = with licenses; [ gpl3Plus ];

Either is fine. The with should be used when multiple licenses are used. If there is only one license it does not matter.
