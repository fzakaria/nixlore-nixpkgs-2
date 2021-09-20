From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_syncserver:_1.8.0_=E2=86=92_1.9.1?=
Date: Mon, 20 Sep 2021 00:28:33 +0000
Message-ID: <136435.rc711828495@nixpkgs.nixlore.dev>
In-Reply-To: <136435.patch.251e7d8acfb7@nixpkgs.nixlore.dev>
References: <136435@nixpkgs.nixlore.dev> <136435.patch.251e7d8acfb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136435#discussion_r711828495
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/venusian/1.2.0.nix b/pkgs/development/python-modules/venusian/1.2.0.nix
> @@ -0,0 +1,30 @@
> [...]
> +    pytest
> +  '';
> +
> +  meta = with lib; {
> +    description = "A library for deferring decorator actions";
> +    homepage = "https://pylonsproject.org/";
> +    license = licenses.bsd0;
> +    maintainers = syncserver.maintainers;

```suggestion
    maintainers = syncserver.meta.maintainers;
```
