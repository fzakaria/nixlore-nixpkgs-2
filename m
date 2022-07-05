From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pyqt6: init at 6.3.1
Date: Tue, 05 Jul 2022 11:33:39 +0000
Message-ID: <177530.rc913693823@nixpkgs.nixlore.dev>
In-Reply-To: <177530.r1028449488@nixpkgs.nixlore.dev>
References: <177530@nixpkgs.nixlore.dev> <177530.r1028449488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177530#discussion_r913693823
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/qutebrowser/qutebrowser-qt6.nix b/pkgs/applications/networking/browsers/qutebrowser/qutebrowser-qt6.nix
> @@ -0,0 +1,131 @@
> [...]
> +    owner = "qutebrowser";
> +    repo = "qutebrowser";
> +    rev = "5a4a2efe5cee66be3161a1df839af6b6623219dc";
> +    sha256 = "sha256-ksXB6G404pyK3v7CQOmAEt+UhNKuHK0bapE/7/ClH+Y=";
> +  };
> +
> +  # Needs tox
> +  doCheck = false;

Please execute what tox would execute. I took a quick look and maybe we only need to add pytestCheckHook.
