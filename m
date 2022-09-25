From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pomodoro: init at 0.1.0
Date: Sun, 25 Sep 2022 11:42:56 +0000
Message-ID: <182212.rc979395835@nixpkgs.nixlore.dev>
In-Reply-To: <182212.rc979384039@nixpkgs.nixlore.dev>
References: <182212@nixpkgs.nixlore.dev> <182212.rc979384039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182212#discussion_r979395835
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pomodoro/default.nix b/pkgs/applications/misc/pomodoro/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  cargoSha256 = "sha256-6ZhWStZebXSwrej36DXifrsrmR1SWW3PwGUX0hqPwE4=";
> +
> +  meta = with lib; {
> +    description = "A simple CLI pomodoro timer using desktop notifications written in Rust";
> +    homepage = "https://github.com/SanderJSA/Pomodoro";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ wamserma annaaurora ];

oki
