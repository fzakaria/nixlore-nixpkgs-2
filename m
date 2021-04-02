From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dapr: 0.9.0 -> 1.0.1
Date: Fri, 02 Apr 2021 16:30:58 +0000
Message-ID: <118325.rc606313461@nixpkgs.nixlore.dev>
In-Reply-To: <118325.patch.c7900f03322a@nixpkgs.nixlore.dev>
References: <118325@nixpkgs.nixlore.dev> <118325.patch.c7900f03322a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118325#discussion_r606313461
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/dapr/cli/default.nix b/pkgs/development/tools/dapr/cli/default.nix
> @@ -2,9 +2,9 @@
> [...]
> -  version = "0.9.0";
> -  sha256 = "1vdbh5pg3j7kqqqhhf4d9xfzbpqmjc4x373sk43pb05prg4w71s7";
> -  vendorSha256 = "19qcpd5i60xmsr8m8mx16imm5falkqcgqpwpx3clfvqxjyflglpp";
> +  version = "1.0.1";
> +  sha256 = "15zz212sm83l6l7npislixxn23fg190b44bfxnrjrlyjbz370kch";
> +  vendorSha256 = "13fb6fdjqrsl74569nh2l7x9w7w61bcvkksj410s2f85bicc29rf";
>  in buildGoModule {
>    inherit pname version vendorSha256;

```suggestion
buildGoModule {
let
  pname = "dapr";
  version = "1.0.1";

  vendorSha256 = "13fb6fdjqrsl74569nh2l7x9w7w61bcvkksj410s2f85bicc29rf";
```
