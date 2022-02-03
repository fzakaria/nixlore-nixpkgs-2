From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sptlrx: init at 0.1.0
Date: Thu, 03 Feb 2022 19:10:19 +0000
Message-ID: <158017.rc798886472@nixpkgs.nixlore.dev>
In-Reply-To: <158017.patch.d44a7cbfbc06@nixpkgs.nixlore.dev>
References: <158017@nixpkgs.nixlore.dev> <158017.patch.d44a7cbfbc06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158017#discussion_r798886472
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sptlrx/default.nix b/pkgs/applications/audio/sptlrx/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  vendorSha256 = "sha256-l5gIbjB2rJyNmZBqrHo4kwClmAgjgDWHTs5KWzrfC08=";
> +
> +  ldflags = [ "-s" "-w" ];
> +
> +  meta = with lib; {
> +    description = "Spotify lyrics in your terminal.";

```suggestion
    description = "Spotify lyrics in your terminal";
```
No full stops in descriptions
