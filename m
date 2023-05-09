From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tfupdate: init at 0.6.7
Date: Tue, 09 May 2023 15:09:37 +0000
Message-ID: <230852.rc1188757190@nixpkgs.nixlore.dev>
In-Reply-To: <230852.patch.1d2893963a65@nixpkgs.nixlore.dev>
References: <230852@nixpkgs.nixlore.dev> <230852.patch.1d2893963a65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230852#discussion_r1188757190
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/tfupdate/default.nix b/pkgs/applications/networking/cluster/tfupdate/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  # Tests start http servers which need to bind to local addresses:
> +  # panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted
> +  __darwinAllowLocalNetworking = true;
> +
> +  meta = with lib; {
> +    description = "Update version constraints in your Terraform configurations";
> +    homepage = "https://github.com/minamijoyo/tfupdate";

```suggestion
    homepage = "https://github.com/minamijoyo/tfupdate";
    changelog = "https://github.com/minamijoyo/tfupdate/blob/${src.rev}/CHANGELOG.md";
```
