From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adcli: init at 0.9.1
Date: Wed, 13 Jul 2022 16:51:55 +0000
Message-ID: <181261.rc920303761@nixpkgs.nixlore.dev>
In-Reply-To: <181261.patch.dd927c3f52aa@nixpkgs.nixlore.dev>
References: <181261@nixpkgs.nixlore.dev> <181261.patch.dd927c3f52aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181261#discussion_r920303761
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/adcli/default.nix b/pkgs/os-specific/linux/adcli/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  version = "0.9.1";
> +
> +  src = fetchFromGitLab {
> +    domain = "gitlab.freedesktop.org";
> +    owner = "realmd";
> +    repo = pname;
> +    rev = version;
> +    sha1 = "sha1-Po8xO07E7rDZqxvzRDJj6TbeZzQ=";

Please use SHA256.
