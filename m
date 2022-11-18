From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.troposphere: init at 4.1.0
Date: Fri, 18 Nov 2022 20:52:43 +0000
Message-ID: <201803.rc1026868668@nixpkgs.nixlore.dev>
In-Reply-To: <201803.patch.22371ac9003c@nixpkgs.nixlore.dev>
References: <201803@nixpkgs.nixlore.dev> <201803.patch.22371ac9003c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201803#discussion_r1026868668
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/awacs/default.nix b/pkgs/development/python-modules/awacs/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  disabledTests = [ "test_examples" ];
> +
> +  pythonImportsCheck = [ "awacs" ];
> +
> +  meta = with lib; {
> +    description = "Amazon Web Access Control Subsystem";
> +    maintainers = with maintainers; [ jlesquembre ];
> +    license = with licenses; [ bsd2 ];

```suggestion
    license = licenses.bsd2;
```
