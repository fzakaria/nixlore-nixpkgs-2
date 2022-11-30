From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wesher: init at 0.2.6
Date: Wed, 30 Nov 2022 15:29:39 +0000
Message-ID: <194169.rc1036118337@nixpkgs.nixlore.dev>
In-Reply-To: <194169.rc1023510425@nixpkgs.nixlore.dev>
References: <194169@nixpkgs.nixlore.dev> <194169.rc1023510425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194169#discussion_r1036118337
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/wesher/default.nix b/pkgs/servers/wesher/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    "-s" "-w" "-X main.version=${version}"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Wireguard overlay mesh network manager";
> +    homepage = "https://github.com/costela/wesher";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ tylerjl ];

Yeah, we can do that but I am pretty sure that bumping x/sys fixes the current error. Did you try that and there where others?
