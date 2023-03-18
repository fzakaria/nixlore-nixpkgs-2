From: "COLAMAroro" <COLAMAroro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulsar: init at 1.103.0
Date: Sat, 18 Mar 2023 23:29:58 +0000
Message-ID: <221862.rc1141208678@nixpkgs.nixlore.dev>
In-Reply-To: <221862.rc1141051112@nixpkgs.nixlore.dev>
References: <221862@nixpkgs.nixlore.dev> <221862.rc1141051112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221862#discussion_r1141208678
X-GitHub-Login: COLAMAroro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/pulsar/default.nix b/pkgs/applications/editors/pulsar/default.nix
> @@ -0,0 +1,159 @@
> [...]
> +    longDescription = ''
> +      A Community-led Hyper-Hackable Text Editor, Forked from Atom, built on Electron.
> +      Designed to be deeply customizable, but still approachable using the default configuration.
> +    '';
> +    homepage = "https://github.com/pulsar-edit/pulsar";
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    license = licenses.mit;
> +    platforms = platforms.x86_64;

As indicated in another comment, the main issue is that I'm not able to test/debug aarch64 Linux (even less so Darwin).
Unless the `platorms` meta attributes represent everything supported upstream, and not everything supported in Nix ?
