From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psi-notify: init at 1.2.1
Date: Fri, 24 Sep 2021 16:15:37 +0000
Message-ID: <139335.rc715743024@nixpkgs.nixlore.dev>
In-Reply-To: <139335.patch.37ec684a5c01@nixpkgs.nixlore.dev>
References: <139335@nixpkgs.nixlore.dev> <139335.patch.37ec684a5c01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139335#discussion_r715743024
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/psi-notify/default.nix b/pkgs/applications/misc/psi-notify/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "cdown";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "0hn37plim1smmlrjjmz8kybyms8pz3wxcgf8vmqjrsqi6bfcym7g";
> +  };
> +
> +  buildInputs = [ systemd libnotify pkg-config ];

```suggestion
  nativeBuildInputs = [ pkg-config ];

  buildInputs = [ libnotify systemd ];
```
