From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-qldb-shell: init at 2.0.0
Date: Mon, 24 Jan 2022 19:53:30 +0000
Message-ID: <149726.rc791102339@nixpkgs.nixlore.dev>
In-Reply-To: <149726.patch.46dd7f68f389@nixpkgs.nixlore.dev>
References: <149726@nixpkgs.nixlore.dev> <149726.patch.46dd7f68f389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149726#discussion_r791102339
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/amazon-qldb-shell/default.nix b/pkgs/development/tools/amazon-qldb-shell/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "An interface to send PartiQL statements to Amazon Quantum Ledger Database (QLDB)";
> +    homepage = "https://github.com/awslabs/amazon-qldb-shell";
> +    license = lib.licenses.asl20;
> +    maintainers = [ lib.maintainers.terlar ];
> +  };

```suggestion
  meta = with lib; {
    description = "An interface to send PartiQL statements to Amazon Quantum Ledger Database (QLDB)";
    homepage = "https://github.com/awslabs/amazon-qldb-shell";
    license = licenses.asl20;
    maintainers = [ maintainers.terlar ];
  };
```
