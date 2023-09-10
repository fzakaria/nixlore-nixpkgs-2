From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appflowy: 0.3.0 -> 0.3.1
Date: Sun, 10 Sep 2023 17:44:11 +0000
Message-ID: <254426.rc1320836173@nixpkgs.nixlore.dev>
In-Reply-To: <254426.patch.f9af019191c6@nixpkgs.nixlore.dev>
References: <254426@nixpkgs.nixlore.dev> <254426.patch.f9af019191c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254426#discussion_r1320836173
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/appflowy/default.nix b/pkgs/applications/office/appflowy/default.nix
> @@ -12,11 +12,11 @@
> [...]
>    pname = "appflowy";
> -  version = "0.3.0";
> +  version = "0.3.1";
>  
>    src = fetchzip {
>      url = "https://github.com/AppFlowy-IO/appflowy/releases/download/${version}/AppFlowy_x86_64-unknown-linux-gnu_ubuntu-20.04.tar.gz";
> -    sha256 = "sha256-05RQtvf6I4/sjGtMDfc5U4esxfFFeTwIuxFAkbr6p4A";
> +    sha256 = "sha256-jIekGA+MG9tvjEyHAI3dcD7lI1JL/qPqRpVO9gRhcTw=";

```suggestion
    hash = "sha256-jIekGA+MG9tvjEyHAI3dcD7lI1JL/qPqRpVO9gRhcTw=";
```
just a small nitpick
