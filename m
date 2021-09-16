From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] amber: init at 0.1.1
Date: Thu, 16 Sep 2021 17:44:32 +0000
Message-ID: <138159.rc710342459@nixpkgs.nixlore.dev>
In-Reply-To: <138159.patch.acdb55278550@nixpkgs.nixlore.dev>
References: <138159@nixpkgs.nixlore.dev> <138159.patch.acdb55278550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138159#discussion_r710342459
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/amber/default.nix b/pkgs/tools/security/amber/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  cargoSha256 = "sha256:0dmhlyrw6yd7p80v7anz5nrd28bcrhq27vzy605dinddvncjn13q";
> +
> +  meta = with lib; {
> +    description = "Manage secret values in-repo via public key cryptography";
> +    homepage = "https://github.com/fpco/amber";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.psibi ];

```suggestion
    maintainers = with maintainers; [ psibi ];
    mainProgram = "amber";
```
