From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testkube: init at 1.10.40
Date: Sat, 13 May 2023 17:42:33 +0000
Message-ID: <218462.rc1193018291@nixpkgs.nixlore.dev>
In-Reply-To: <218462.patch.d6deaa9202b4@nixpkgs.nixlore.dev>
References: <218462@nixpkgs.nixlore.dev> <218462.patch.d6deaa9202b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218462#discussion_r1193018291
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/testkube/default.nix b/pkgs/development/tools/testkube/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Kubernetes-native testing framework for test execution and orchestration";
> +    homepage = "https://testkube.io/";
> +    license = licenses.mit;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ mausch ];

```suggestion
    maintainers = with maintainers; [ mausch tricktron ];
```
