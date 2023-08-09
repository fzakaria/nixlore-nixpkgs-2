From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] btrfs-assistant: init at 1.8
Date: Wed, 09 Aug 2023 03:13:31 +0000
Message-ID: <245930.rc1287883831@nixpkgs.nixlore.dev>
In-Reply-To: <245930.patch.7f6f891cb6d4@nixpkgs.nixlore.dev>
References: <245930@nixpkgs.nixlore.dev> <245930.patch.7f6f891cb6d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245930#discussion_r1287883831
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/btrfs-assistant/default.nix b/pkgs/tools/misc/btrfs-assistant/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +      --replace '/usr/bin/snapper' "${snapper}/bin/snapper"'';
> +
> +  qtWrapperArgs = [
> +    "--prefix PATH : ${runtimeDeps}"
> +  ];
> +
> +  meta = {
> +    description = "Btrfs Assistant is a GUI management tool to make managing a Btrfs filesystem easier.";

Short descriptions 
1. should not  be self-referent
2. should not end in punctuation


```suggestion
    description = "A GUI management tool to make managing a Btrfs filesystem easier";
```
