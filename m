From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flare-signal: init at 0.6.0
Date: Mon, 06 Feb 2023 10:20:44 +0000
Message-ID: <214830.rc1097190412@nixpkgs.nixlore.dev>
In-Reply-To: <214830.patch.faeefbe1b993@nixpkgs.nixlore.dev>
References: <214830@nixpkgs.nixlore.dev> <214830.patch.faeefbe1b993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214830#discussion_r1097190412
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/flare-signal/default.nix b/pkgs/applications/networking/instant-messengers/flare-signal/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    protobuf
> +  ];
> +
> +  meta = {
> +    changelog = "https://gitlab.com/Schmiddiii/flare/-/blob/${src.rev}/CHANGELOG.md";
> +    description = "An unofficial Signal GTK client";
> +    homepage = "https://gitlab.com/Schmiddiii/flare";
> +    license = lib.licenses.agpl3Plus;

Ack: https://gitlab.com/Schmiddiii/flare/-/blob/5b45d81088e01beb36e8865b1adbe69bdb1e0af3/LICENSE#L637-638
