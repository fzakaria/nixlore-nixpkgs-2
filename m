From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srvc: 0.8.0 -> 0.9.0
Date: Tue, 13 Dec 2022 02:28:56 +0000
Message-ID: <205861.rc1046599397@nixpkgs.nixlore.dev>
In-Reply-To: <205861.patch.6f4d63b20543@nixpkgs.nixlore.dev>
References: <205861@nixpkgs.nixlore.dev> <205861.patch.6f4d63b20543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205861#discussion_r1046599397
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/srvc/default.nix b/pkgs/applications/version-management/srvc/default.nix
> @@ -1,26 +1,27 @@
> [...]
> +  # remove timeouts in tests to make them less flaky
> +  TEST_SRVC_DISABLE_TIMEOUT = 1;
>  
>    meta = with lib; {
> +    changelog =
> +      "https://github.com/insilica/rs-srvc/blob/v${version}/CHANGELOG.md";
>      description = "Sysrev version control";
>      homepage = "https://github.com/insilica/rs-srvc";

```suggestion
    description = "Sysrev version control";
    homepage = "https://github.com/insilica/rs-srvc";
    changelog = "https://github.com/insilica/rs-srvc/blob/v${version}/CHANGELOG.md";
```
