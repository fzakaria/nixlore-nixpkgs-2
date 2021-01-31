From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/weechat: add binary
Date: Sun, 31 Jan 2021 11:49:26 +0000
Message-ID: <111443.rc567414062@nixpkgs.nixlore.dev>
In-Reply-To: <111443.patch.1bf9ebc8b2a4@nixpkgs.nixlore.dev>
References: <111443@nixpkgs.nixlore.dev> <111443.patch.1bf9ebc8b2a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111443#discussion_r567414062
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/weechat.nix b/nixos/modules/services/misc/weechat.nix
> @@ -20,6 +20,7 @@ in
>        type = types.str;
>      };
>      binary = mkOption {
> +      type = types.str;

```suggestion
      type = types.path;
```
