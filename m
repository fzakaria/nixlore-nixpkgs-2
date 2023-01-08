From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youki: init at 0.0.4
Date: Sun, 08 Jan 2023 15:58:30 +0000
Message-ID: <209617.rc1064165570@nixpkgs.nixlore.dev>
In-Reply-To: <209617.patch.9245a1823677@nixpkgs.nixlore.dev>
References: <209617@nixpkgs.nixlore.dev> <209617.patch.9245a1823677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209617#discussion_r1064165570
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/youki/default.nix b/pkgs/applications/virtualization/youki/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  cargoSha256 = "sha256-PT1kVo4gQFH9sIprEoAioNvDL/soMHcA2utEiQJPS/0=";
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "A container runtime written in Rust";
> +    homepage = "https://containers.github.io/youki/";

```suggestion
    homepage = "https://containers.github.io/youki/";
    changelog = "https://github.com/containers/youki/releases/tag/v${version}";
```
