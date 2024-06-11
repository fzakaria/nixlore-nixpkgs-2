From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opentelemetry-collector-builder: init at 0.101.0
Date: Tue, 11 Jun 2024 21:35:43 +0000
Message-ID: <258467.rc1635506053@nixpkgs.nixlore.dev>
In-Reply-To: <258467@nixpkgs.nixlore.dev>
References: <258467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258467#discussion_r1635506053
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/opentelemetry-collector/ocb.nix b/pkgs/tools/misc/opentelemetry-collector/ocb.nix
> @@ -0,0 +1,55 @@
> [...]
> +    hash = "sha256-mHuno6meQLWtzP8hGXK37O8SbIyeh3vEvMwwKFM624s=";
> +    fetchSubmodules = true;
> +  };
> +
> +  modRoot = "cmd/builder";
> +  vendorHash = "sha256-ZLARDZltb7ZPt4iLzHkhUesCqGPD88uEJMkeGzVf7Rc=";
> +
> +  nativeBuildInputs = with pkgs; [

```suggestion
  nativeBuildInputs = [
```
