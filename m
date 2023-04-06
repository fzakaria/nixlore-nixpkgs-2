From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpu_rec: init at unstable-2021-06-21
Date: Thu, 06 Apr 2023 02:44:56 +0000
Message-ID: <223942.rc1159229490@nixpkgs.nixlore.dev>
In-Reply-To: <223942.patch.22a8b59e462a@nixpkgs.nixlore.dev>
References: <223942@nixpkgs.nixlore.dev> <223942.patch.22a8b59e462a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223942#discussion_r1159229490
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/cpu_rec/default.nix b/pkgs/tools/security/cpu_rec/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    # Unfortunately cpu_rec expects the corpus to be next to the script
> +    cp -r cpu_rec_corpus $out/bin
> +    mv $out/bin/cpu_rec.py $out/bin/cpu_rec
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/airbus-seclab/cpu_rec";
> +    description = "cpu_rec is a tool that recognizes cpu instructions in an arbitrary binary file.";

```suggestion
    description = "A tool that recognizes cpu instructions in an arbitrary binary file";
```
