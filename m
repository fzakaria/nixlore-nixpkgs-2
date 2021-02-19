From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: add musescore
Date: Fri, 19 Feb 2021 20:22:38 +0000
Message-ID: <111643.rc579454222@nixpkgs.nixlore.dev>
In-Reply-To: <111643.rc579355524@nixpkgs.nixlore.dev>
References: <111643@nixpkgs.nixlore.dev> <111643.rc579355524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111643#discussion_r579454222
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/musescore.nix b/nixos/tests/musescore.nix
> @@ -0,0 +1,36 @@
> [...]
> +  in ''
> +    start_all()
> +    machine.wait_for_x()
> +
> +    # start KeePassXC window
> +    machine.execute("su - alice -c mscore &")
> +
> +    machine.wait_for_text("MuseScore")

Looking into it! Is it ok to upload a fixture file (a midi export) against which I can diff so I know that the right content has been generated? Or is that too bloated (in terms of repo size)?
