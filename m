From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cariddi: init at 1.1
Date: Fri, 01 Oct 2021 02:01:07 +0000
Message-ID: <139863.rc719887171@nixpkgs.nixlore.dev>
In-Reply-To: <139863.patch.3f3dc884fb7a@nixpkgs.nixlore.dev>
References: <139863@nixpkgs.nixlore.dev> <139863.patch.3f3dc884fb7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139863#discussion_r719887171
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/cariddi/default.nix b/pkgs/tools/security/cariddi/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "0cwkycydwndda11m1jszbxchpqabrgspj17y2aj3y3m2x446h27z";
> +  };
> +
> +  vendorSha256 = "0rmiya517i9s4l9nxzwly5vq8cqhhpq66rc7y4sapyaihx20ai3r";
> +
> +
> +  meta = with lib; {

```suggestion
  vendorSha256 = "0rmiya517i9s4l9nxzwly5vq8cqhhpq66rc7y4sapyaihx20ai3r";

  meta = with lib; {
```
