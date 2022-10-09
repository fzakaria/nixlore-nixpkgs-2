From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pritunl-client: init at 1.3.3300.95
Date: Sun, 09 Oct 2022 22:08:33 +0000
Message-ID: <195067.rc990846839@nixpkgs.nixlore.dev>
In-Reply-To: <195067.patch.98f55dff1a65@nixpkgs.nixlore.dev>
References: <195067@nixpkgs.nixlore.dev> <195067.patch.98f55dff1a65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195067#discussion_r990846839
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pritunl-client/default.nix b/pkgs/tools/networking/pritunl-client/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  postInstall = ''
> +    mv $out/bin/cli $out/bin/pritunl-client
> +  '';
> +
> +  meta = with lib; {
> +    description = "Pritunl OpenVPN client CLI";
> +    homepage = "https://github.com/pritunl/pritunl-client-electron/tree/master/cli";

```suggestion
    homepage = "https://github.com/pritunl/pritunl-client-electron/";
```
