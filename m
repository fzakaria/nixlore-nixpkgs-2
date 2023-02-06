From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flare-signal: init at 0.5.3
Date: Mon, 06 Feb 2023 10:20:27 +0000
Message-ID: <198435.rc1097190127@nixpkgs.nixlore.dev>
In-Reply-To: <198435.patch.7c62bfae2aa6@nixpkgs.nixlore.dev>
References: <198435@nixpkgs.nixlore.dev> <198435.patch.7c62bfae2aa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198435#discussion_r1097190127
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/flare-signal/default.nix b/pkgs/applications/networking/instant-messengers/flare-signal/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    libsecret
> +    protobuf
> +  ];
> +
> +  meta = with lib; {
> +    description = "A unofficial Signal GTK client.";
> +    homepage = "https://gitlab.com/Schmiddiii/flare";
> +    license = licenses.agpl3;

Ack: https://gitlab.com/Schmiddiii/flare/-/blob/5b45d81088e01beb36e8865b1adbe69bdb1e0af3/LICENSE#L637-638
