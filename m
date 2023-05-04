From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinc-client: init at 18.2.7
Date: Thu, 04 May 2023 21:22:30 +0000
Message-ID: <226898.rc1185532017@nixpkgs.nixlore.dev>
In-Reply-To: <226898.patch.e0ea2b3e0a93@nixpkgs.nixlore.dev>
References: <226898@nixpkgs.nixlore.dev> <226898.patch.e0ea2b3e0a93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226898#discussion_r1185532017
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/cinc-client/gemset.nix b/pkgs/tools/misc/cinc-client/gemset.nix
> @@ -0,0 +1,1207 @@
> [...]
> +  };
> +  chef = {
> +    dependencies = ["addressable" "aws-sdk-s3" "aws-sdk-secretsmanager" "chef-config" "chef-utils" "chef-vault" "chef-zero" "corefoundation" "diff-lcs" "erubis" "ffi" "ffi-libarchive" "ffi-yajl" "iniparse" "inspec-core" "license-acceptance" "mixlib-archive" "mixlib-authentication" "mixlib-cli" "mixlib-log" "mixlib-shellout" "net-ftp" "net-sftp" "ohai" "plist" "proxifier2" "syslog-logger" "train-core" "train-rest" "train-winrm" "unf_ext" "uuidtools" "vault"];
> +    groups = ["default"];
> +    platforms = [];
> +    source = {
> +      remotes = ["https://packagecloud.io/cinc-project/stable"];
> +      sha256 = "0yl42hjyid729a371p3xw0h4318adhx3rb39wvi6i6np8picircf";

```suggestion
      sha256 = "sha256-4pGl4ZAtjcdRqdv4SQ6BvfYPP9b/Xgjhsun0LHyUo9s=";
```
are they doing ninja updates?
