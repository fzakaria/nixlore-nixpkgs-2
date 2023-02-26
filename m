From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] speedtest-rs: init at 0.1.4
Date: Sun, 26 Feb 2023 14:35:06 +0000
Message-ID: <218429.rc1118096735@nixpkgs.nixlore.dev>
In-Reply-To: <218429.patch.4af3342a93d3@nixpkgs.nixlore.dev>
References: <218429@nixpkgs.nixlore.dev> <218429.patch.4af3342a93d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218429#discussion_r1118096735
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/speedtest-rs/default.nix b/pkgs/tools/networking/speedtest-rs/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  cargoSha256 = "sha256-4TJEM+oMjx/aaZgY2Y679pYFTdEWWFpWDYrK/o2b5UM=";
> +
> +  meta = with lib; {
> +    description = "Command line internet speedtest tool written in rust";
> +    homepage = "https://github.com/nelsonjchen/speedtest-rs";

Tools can benefit from a changelog entry as some are able to add those information of the commit message or the PR description.

```suggestion
    homepage = "https://github.com/nelsonjchen/speedtest-rs";
    changelog = "https://github.com/nelsonjchen/speedtest-rs/blob/v${version}/CHANGELOG.md";
```
