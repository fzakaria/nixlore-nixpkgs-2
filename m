From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colima: 0.5.5 -> 0.5.6
Date: Sun, 08 Oct 2023 05:04:23 +0000
Message-ID: <259681.rc1349627256@nixpkgs.nixlore.dev>
In-Reply-To: <259681.patch.e78ba9972f30@nixpkgs.nixlore.dev>
References: <259681@nixpkgs.nixlore.dev> <259681.patch.e78ba9972f30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259681#discussion_r1349627256
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/colima/default.nix b/pkgs/applications/virtualization/colima/default.nix
> @@ -17,13 +17,13 @@
> [...]
> +  version = "0.5.6";
>  
>    src = fetchFromGitHub {
>      owner = "abiosoft";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-i+JveX9cXF+2Po5NFM8HTmwcSJJ/iSPrlwbA/7aNhc0=";
> +    sha256 = "sha256-1Tvh1K/jdJoCHeDO1ckbd793UqB6pn4Qvts3vk8PFTM=";

non-blocking
```suggestion
    hash = "sha256-1Tvh1K/jdJoCHeDO1ckbd793UqB6pn4Qvts3vk8PFTM=";
```
