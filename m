From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.auditok: init at 0.1.5
Date: Fri, 01 Sep 2023 07:27:59 +0000
Message-ID: <252715.rc1312672696@nixpkgs.nixlore.dev>
In-Reply-To: <252715@nixpkgs.nixlore.dev>
References: <252715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252715#discussion_r1312672696
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/auditok_0_1_5/default.nix b/pkgs/development/python-modules/auditok_0_1_5/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  unittestFlagsArray = [ "-s" "tests" ];
> +
> +  pythonImportsCheck = [ "auditok" ];
> +
> +  meta = with lib; {
> +    description = "Audio Activity Detection tool that can process online data as well as audio files";
> +    homepage = "https://github.com/amsehili/auditok/";

```suggestion
    homepage = "https://github.com/amsehili/auditok/";
    changelog = "https://github.com/amsehili/auditok/blob/v${version}/CHANGELOG";
```
