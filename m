From: "divanorama" <divanorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_5: 5.2.0 -> 5.3.2
Date: Mon, 07 Nov 2022 20:05:18 +0000
Message-ID: <200033.rc1015848744@nixpkgs.nixlore.dev>
In-Reply-To: <200033.patch.9a82a9b52489@nixpkgs.nixlore.dev>
References: <200033@nixpkgs.nixlore.dev> <200033.patch.9a82a9b52489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200033#discussion_r1015848744
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/envoy/default.nix b/pkgs/servers/http/envoy/default.nix
> @@ -83,8 +83,8 @@ buildBazelPackage rec {
>  
>    fetchAttrs = {
>      sha256 = {
> -      x86_64-linux = "10f1lcn8pynqcj2hlz100zbpmawvn0f2hwpcw3m9v6v3fcs2l6pr";
> -      aarch64-linux = "1na7gna9563mm1y7sy34fh64f1kxz151xn26zigbi9amwcpjbav6";
> +      x86_64-linux = "sha256-l/BWUKmLr5m6OJDLMMuXA4w6eRX7jEzNMd8xV0vF+Rc=";
> +      aarch64-linux = "sha256-/jYUnuOESJ7FfszRk1QptFpuL/ch0DroHTJXdLaqsCk=";

```suggestion
      aarch64-linux = "sha256-/L/QC1nOLqLUGoXfNSXYqA+QHJ8euLLXPvfNEpTGBBc=";
```
ofborg produces this value (should probably investigate the difference somehow)
