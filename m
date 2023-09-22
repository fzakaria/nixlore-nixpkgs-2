From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vpp: init at 23.06
Date: Fri, 22 Sep 2023 07:41:11 +0000
Message-ID: <256601.rc1334007724@nixpkgs.nixlore.dev>
In-Reply-To: <256601.patch.eaf95021d2e6@nixpkgs.nixlore.dev>
References: <256601@nixpkgs.nixlore.dev> <256601.patch.eaf95021d2e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256601#discussion_r1334007724
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/vpp/quicly/default.nix b/pkgs/servers/vpp/quicly/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  installPhase = ''
> +    make -C build-quicly install
> +    make picotls-core picotls-openssl -C build-picotls install
> +  '';
> +
> +  meta = with lib; {
> +    description = "";

```suggestion
    description = "An IETF QUIC protocol implementation, written from the ground up to be used primarily within the H2O HTTP server";
```
