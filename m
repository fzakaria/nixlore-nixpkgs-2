From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SHADERed: 1.4.1 -> 1.5.6
Date: Sun, 31 Oct 2021 21:52:05 +0000
Message-ID: <143915.rc739881129@nixpkgs.nixlore.dev>
In-Reply-To: <143915.patch.cbe0750bc34b@nixpkgs.nixlore.dev>
References: <143915@nixpkgs.nixlore.dev> <143915.patch.cbe0750bc34b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143915#discussion_r739881129
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/shadered/default.nix b/pkgs/development/tools/shadered/default.nix
> @@ -11,14 +11,14 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "dfranx";
>      repo = pname;
>      rev = "v${version}";
>      fetchSubmodules = true;
> -    sha256 = "ivOd4NJgx5KWSDnXSBQLMrdvBuOm8NRzcb2S4lvOrms=";
> +    sha256 = "sha256:0drf8wwx0gcmi22jq2yyjy7ppxynfq172wqakchscm313j248fjr";

```suggestion
    sha256 = "0drf8wwx0gcmi22jq2yyjy7ppxynfq172wqakchscm313j248fjr";
```
