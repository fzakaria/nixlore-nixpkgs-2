From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dapr-cli: init at 0.9.0
Date: Thu, 06 Aug 2020 04:58:44 +0000
Message-ID: <94761.rc466146616@nixpkgs.nixlore.dev>
In-Reply-To: <94761.patch.cb3ba43e4305@nixpkgs.nixlore.dev>
References: <94761@nixpkgs.nixlore.dev> <94761.patch.cb3ba43e4305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94761#discussion_r466146616
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/dapr/cli/default.nix b/pkgs/development/tools/dapr/cli/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  pname = "dapr";
> +  version = "0.9.0";
> +  sha256 = "1vdbh5pg3j7kqqqhhf4d9xfzbpqmjc4x373sk43pb05prg4w71s7";
> +  vendorSha256 = "19qcpd5i60xmsr8m8mx16imm5falkqcgqpwpx3clfvqxjyflglpp";
> +in buildGoModule {
> +  pname = pname;
> +  name = "${pname}-${version}";
> +  version = version;

```suggestion
```
