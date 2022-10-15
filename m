From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coldsnap: init at 0.4.2
Date: Sat, 15 Oct 2022 11:05:40 +0000
Message-ID: <196035.rc996290737@nixpkgs.nixlore.dev>
In-Reply-To: <196035.patch.2499446e9ece@nixpkgs.nixlore.dev>
References: <196035@nixpkgs.nixlore.dev> <196035.patch.2499446e9ece@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196035#discussion_r996290737
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/coldsnap/default.nix b/pkgs/tools/admin/coldsnap/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  cargoSha256 = "sha256-VpXwuYNtLDtQsQIVidAwwdQujfhUqTFs6DMuUCMt/jw=";
> +
> +  buildInputs = [ openssl ];
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/awslabs/coldsnap";
> +    description = "A command line interface for Amazon EBS snapshots ";

```suggestion
    description = "A command line interface for Amazon EBS snapshots ";
    changelog = "https://github.com/awslabs/coldsnap/blob/${src.rev}/CHANGELOG.md";
```
