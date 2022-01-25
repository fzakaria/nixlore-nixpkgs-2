From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] system76-oled: init at 0.1.4
Date: Tue, 25 Jan 2022 01:16:44 +0000
Message-ID: <156637.rc791279584@nixpkgs.nixlore.dev>
In-Reply-To: <156637.patch.2a48bde317ab@nixpkgs.nixlore.dev>
References: <156637@nixpkgs.nixlore.dev> <156637.patch.2a48bde317ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156637#discussion_r791279584
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/system76-oled/default.nix b/pkgs/os-specific/linux/system76-oled/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "pop-os";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256:0xy6fpr9k5wnq074flsxm1k27svvk4pvqyryhdsw1jpch46lzm1f";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config makeWrapper ];

```suggestion
  nativeBuildInputs = [ pkg-config ];
```
Not used
