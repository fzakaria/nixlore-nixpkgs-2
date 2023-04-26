From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinc-auditor: init at 5.21.29
Date: Wed, 26 Apr 2023 18:25:17 +0000
Message-ID: <226893.rc1178246250@nixpkgs.nixlore.dev>
In-Reply-To: <226893.patch.7634602e421a@nixpkgs.nixlore.dev>
References: <226893@nixpkgs.nixlore.dev> <226893.patch.7634602e421a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226893#discussion_r1178246250
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/cinc-auditor/gemset.nix b/pkgs/tools/misc/cinc-auditor/gemset.nix
> @@ -0,0 +1,2230 @@
> [...]
> +  };
> +  inspec-core = {
> +    dependencies = ["addressable" "chef-telemetry" "faraday" "faraday-follow_redirects" "hashie" "license-acceptance" "method_source" "mixlib-log" "multipart-post" "parallel" "parslet" "pry" "rspec" "rspec-its" "rubyzip" "semverse" "sslshake" "thor" "tomlrb" "train-core" "tty-prompt" "tty-table"];
> +    groups = ["default"];
> +    platforms = [];
> +    source = {
> +      remotes = ["https://packagecloud.io/cinc-project/stable"];
> +      sha256 = "1irzd4nms4fpv5llkqsx8mlgyhgsibkzk293w31yixarg3jbnvd7";

```suggestion
      sha256 = "0ik98jqr0js3dxl11jl0n1rqi82kcf47ynh393bn48y8cdcn80yd";
```
