From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cf-vault: init at 0.0.11
Date: Fri, 04 Mar 2022 09:41:56 +0000
Message-ID: <161210.rc819414608@nixpkgs.nixlore.dev>
In-Reply-To: <161210.patch.90c51e1444bd@nixpkgs.nixlore.dev>
References: <161210@nixpkgs.nixlore.dev> <161210.patch.90c51e1444bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161210#discussion_r819414608
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/cf-vault/default.nix b/pkgs/tools/admin/cf-vault/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    owner = "jacobbednarz";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-Imd9qeT4xg5ujVPLHSSqoteSPl9t97q3Oc4C/vzHphg=";
> +  };
> +
> +
> +  vendorSha256 = null;

Fails to build. Upstream doesn't have a vendor dir so this needs to be set.

```suggestion
  vendorSha256 = "sha256-PkmbVg5HnsUaSL/Kp3YJVdyzpjgvr/p9mKNmOubwXQA=";
```
