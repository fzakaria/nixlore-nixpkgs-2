From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lomiri.lomiri-ui-toolkit: init at 1.3.5011
Date: Fri, 24 Nov 2023 18:31:16 +0000
Message-ID: <241717.rc1404584245@nixpkgs.nixlore.dev>
In-Reply-To: <241717.rc1404394740@nixpkgs.nixlore.dev>
References: <241717@nixpkgs.nixlore.dev> <241717.rc1404394740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241717#discussion_r1404584245
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix b/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix
> @@ -0,0 +1,344 @@
> [...]
> +    qtsystems
> +  ];
> +
> +  propagatedBuildInputs = [
> +    qtfeedback
> +    qtgraphicaleffects
> +    qtsvg
> +    qtwayland

I think it *may* have fixed usage of `lomiri.propagatedBuildInputs` for pre-check setup in some reverse dependencies actually… ehh. Building `lomiri-terminal-app` without re-propagated `qtwayland` produces wrapping that looks identical so you're right. I'm sure if whatever that was fixing comes up again, I'll notice it again. :slightly_smiling_face:
