From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/moodle-dl: init module
Date: Mon, 28 Apr 2025 08:25:21 +0000
Message-ID: <118192.rc2063163306@nixpkgs.nixlore.dev>
In-Reply-To: <118192.patch.f063bceb82e1@nixpkgs.nixlore.dev>
References: <118192@nixpkgs.nixlore.dev> <118192.patch.f063bceb82e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118192#discussion_r2063163306
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/moodle-dl.nix b/nixos/modules/services/networking/moodle-dl.nix
> @@ -0,0 +1,82 @@
> [...]
> +      enable = mkEnableOption "moodle-dl, a Moodle downloader";
> +
> +      settings = mkOption {
> +        default = {};
> +        type = json.type;
> +        description = ''
> +          Configuration for moodle-dl. For a full example, see
> +          <link xlink:href="https://github.com/C0D3D3V/Moodle-Downloader-2/wiki/Config.json"/>.

```suggestion
          <link xlink:href="https://github.com/C0D3D3V/Moodle-DL/wiki/Example-Config.json-and-Options"/>.
```
