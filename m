From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ec2-metadata-mock: init at 1.9.2
Date: Tue, 05 Oct 2021 15:05:25 +0000
Message-ID: <140589.rc722336958@nixpkgs.nixlore.dev>
In-Reply-To: <140589.patch.f12fcc782df1@nixpkgs.nixlore.dev>
References: <140589@nixpkgs.nixlore.dev> <140589.patch.f12fcc782df1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140589#discussion_r722336958
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ec2-metadata-mock/default.nix b/pkgs/development/tools/ec2-metadata-mock/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Amazon EC2 Metadata Mock";
> +    homepage = "https://github.com/aws/amazon-ec2-metadata-mock";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ ymatsiuk ];
> +    platforms = platforms.unix;

```suggestion
```
that is the default
