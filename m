From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] credhub-cli: init at 2.9.0
Date: Wed, 23 Dec 2020 12:29:10 +0000
Message-ID: <107454.rc547935423@nixpkgs.nixlore.dev>
In-Reply-To: <107454.patch.c5760e466815@nixpkgs.nixlore.dev>
References: <107454@nixpkgs.nixlore.dev> <107454.patch.c5760e466815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107454#discussion_r547935423
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/credhub-cli/default.nix b/pkgs/tools/admin/credhub-cli/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Provides a command line interface to interact with CredHub servers";
> +    homepage = "https://github.com/cloudfoundry-incubator/credhub-cli";
> +    maintainers = with stdenv.lib.maintainers; [ ris ];
> +    license = stdenv.lib.licenses.asl20;
> +  };

```suggestion
  meta = with stdenv.lib; {
    description = "Provides a command line interface to interact with CredHub servers";
    homepage = "https://github.com/cloudfoundry-incubator/credhub-cli";
    maintainers = with maintainers; [ ris ];
    license = licenses.asl20;
  };
```
