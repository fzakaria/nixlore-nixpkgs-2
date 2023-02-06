From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rime-cli: init at 0.0.3
Date: Mon, 06 Feb 2023 05:30:54 +0000
Message-ID: <214844.rc1096959997@nixpkgs.nixlore.dev>
In-Reply-To: <214844.rc1096957706@nixpkgs.nixlore.dev>
References: <214844@nixpkgs.nixlore.dev> <214844.rc1096957706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214844#discussion_r1096959997
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/rime-cli/default.nix b/pkgs/applications/office/rime-cli/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  };
> +
> +  vendorHash = null;
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/puddinging/rime-cli";
> +    changelog = "https://github.com/puddinging/rime-cli/releases/tag/v${version}";
> +    description = "关于小狼毫输入法的一个小工具";

that is what their github repo lists as the cli description, and I was hesitant to trust google translate:
```suggestion
    description = "A command line tool to add customized vocabulary for Rime IME";
```
