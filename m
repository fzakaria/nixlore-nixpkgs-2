From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshportal: init at 1.18.5
Date: Thu, 20 Jan 2022 02:06:33 +0000
Message-ID: <154324.rc788292555@nixpkgs.nixlore.dev>
In-Reply-To: <154324.patch.20c764c2f85a@nixpkgs.nixlore.dev>
References: <154324@nixpkgs.nixlore.dev> <154324.patch.20c764c2f85a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154324#discussion_r788292555
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sshportal/default.nix b/pkgs/servers/sshportal/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  vendorSha256 = "0fnn455adw4bhz68dpqaii08wv7lifdd5kx95rpqxsi2sqrzr4br";
> +
> +  meta = with lib; {
> +    description = "Simple, fun and transparent SSH (and telnet) bastion server";
> +    homepage = "https://manfred.life/sshportal";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ zaninime ];
> +    platforms = platforms.all;

```suggestion
```
default to linux+darwin and only works there
