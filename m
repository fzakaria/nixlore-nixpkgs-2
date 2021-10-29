From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update lemmy UI
Date: Fri, 29 Oct 2021 10:11:23 +0000
Message-ID: <143611.rc739108901@nixpkgs.nixlore.dev>
In-Reply-To: <143611.patch.75222dc55e2f@nixpkgs.nixlore.dev>
References: <143611@nixpkgs.nixlore.dev> <143611.patch.75222dc55e2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143611#discussion_r739108901
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/lemmy/ui.nix b/pkgs/servers/web-apps/lemmy/ui.nix
> @@ -20,27 +23,26 @@ let
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "LemmyNet";
>      repo = name;
>      rev = version;
>      fetchSubmodules = true;
> -    sha256 = "sha256-iFLJqUnz4m9/JTSaJSUugzY5KkiKtH0sMYY4ALm2Ebk=";
> +    sha256 = pinData.ui-sha256;

```suggestion
    sha256 = pinData.uiSha256;
```
