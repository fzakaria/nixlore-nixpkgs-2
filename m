From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netassert: init at 2.0.1
Date: Sun, 23 Apr 2023 20:19:47 +0000
Message-ID: <227838.rc1174637934@nixpkgs.nixlore.dev>
In-Reply-To: <227838.patch.5819fa495dde@nixpkgs.nixlore.dev>
References: <227838@nixpkgs.nixlore.dev> <227838.patch.5819fa495dde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227838#discussion_r1174637934
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/netassert/default.nix b/pkgs/tools/networking/netassert/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  postBuild = ''
> +    mv $GOPATH/bin/{cli,netassert}
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/controlplaneio/netassert";
> +    changelog = "https://github.com/controlplaneio/netassert/blob/${src.rev}/CHANGELOG.md";
> +    description = "NetAssert is a command line utility to test network connectivity between kubernetes objects";

```suggestion
    description = "A command line utility to test network connectivity between kubernetes objects";
```

Short `description` should not be self-referent.
