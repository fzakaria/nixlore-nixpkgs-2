From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfrankenstein: init at 0.9.1
Date: Thu, 09 Jun 2022 14:11:03 +0000
Message-ID: <177031.rc893556207@nixpkgs.nixlore.dev>
In-Reply-To: <177031.patch.ff0abe086656@nixpkgs.nixlore.dev>
References: <177031@nixpkgs.nixlore.dev> <177031.patch.ff0abe086656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177031#discussion_r893556207
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/pdfrankenstein/default.nix b/pkgs/applications/office/pdfrankenstein/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +        poppler_utils
> +        qpdf
> +      ]}
> +  '';
> +
> +
> +  meta = with lib; {
> +    description = "GUI tool that intends to fill the gap on Linux where a good capable PDF annotator like Adobe Acrobat does not exist.";

```suggestion
    description = "A capable GUI PDF annotator";
```

The long string can maybe go into `longDescription`
