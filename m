From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuhi: init at 0.5
Date: Mon, 03 Jan 2022 16:32:13 +0000
Message-ID: <153353.rc777580377@nixpkgs.nixlore.dev>
In-Reply-To: <153353.patch.d551a1ce219f@nixpkgs.nixlore.dev>
References: <153353@nixpkgs.nixlore.dev> <153353.patch.d551a1ce219f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153353#discussion_r777580377
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tuhi/default.nix b/pkgs/applications/misc/tuhi/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  name = "tuhi";
> +  version = "0.5";
> +
> +  dontWrapGApps = true;
> +  preFixup = ''
> +    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
> +  '';
> +  nativeBuildInputs = [

```suggestion
  
  nativeBuildInputs = [
```
