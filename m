From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hey-mail: init at 1.1.0
Date: Sun, 28 Mar 2021 21:46:39 +0000
Message-ID: <117878.rc602937205@nixpkgs.nixlore.dev>
In-Reply-To: <117878.patch.de4ea338c569@nixpkgs.nixlore.dev>
References: <117878@nixpkgs.nixlore.dev> <117878.patch.de4ea338c569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117878#discussion_r602937205
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/hey-mail/default.nix b/pkgs/applications/networking/mailreaders/hey-mail/default.nix
> @@ -0,0 +1,121 @@
> [...]
> +  mkdir -p "$out/share/applications/"
> +  cp "$out/meta/gui/hey-mail.desktop" "$out/share/applications/"
> +
> +  # icon
> +  mkdir -p "$out/share/icons/"
> +  ln -s "$out/meta/gui/icon.png" "$out/share/icons/hey-mail.png"
> +
> +  runHook postInstall

Please intent the string with two spaces like I did above.
