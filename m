From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obsidian: 0.14.2 -> 0.14.5
Date: Tue, 19 Apr 2022 08:52:34 +0000
Message-ID: <168339.rc852776624@nixpkgs.nixlore.dev>
In-Reply-To: <168339.patch.076209afea53@nixpkgs.nixlore.dev>
References: <168339@nixpkgs.nixlore.dev> <168339.patch.076209afea53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168339#discussion_r852776624
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/obsidian/default.nix b/pkgs/applications/misc/obsidian/default.nix
> @@ -25,7 +25,7 @@ let
>    filename = if stdenv.isDarwin then "Obsidian-${version}-universal.dmg" else "obsidian-${version}.tar.gz";
>    src = fetchurl {
>      url = "https://github.com/obsidianmd/obsidian-releases/releases/download/v${version}/${filename}";
> -    sha256 = if stdenv.isDarwin then "128kgqkf54ljkglwqa6i0qnfqhhmsv7hwbaqnml95n5dzyxrbm4s" else "00gip6pvkbywywlx71j87sxyh8yhkd36i1ydncbpnhsplr6smsq3";
> +    sha256 = if stdenv.isDarwin then "128kgqkf54ljkglwqa6i0qnfqhhmsv7hwbaqnml95n5dzyxrbm4s" else "CF5BD1ihDgRc2+bxqEHZb8YcTduzgUMLX4yUek03+tY=";

It will be nice if someone can fix the updateScript, otherwise the bot will never update the hash for darwin.

```suggestion
    sha256 = if stdenv.isDarwin then "0lnq5lpcvscfs96n98ic71q3l52vvji4sbzyr43gvgwhf05r8j2k" else "CF5BD1ihDgRc2+bxqEHZb8YcTduzgUMLX4yUek03+tY=";
```
