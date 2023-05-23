From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git-cache: init at 2018-06-18
Date: Tue, 23 May 2023 14:51:31 +0000
Message-ID: <227295.rc1202480376@nixpkgs.nixlore.dev>
In-Reply-To: <227295.patch.d251d754dfa6@nixpkgs.nixlore.dev>
References: <227295@nixpkgs.nixlore.dev> <227295.patch.d251d754dfa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227295#discussion_r1202480376
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-cache/default.nix b/pkgs/applications/version-management/git-cache/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  pname = "git-cache";
> +  version = "2018-06-18";
> +
> +  src = fetchFromGitHub {
> +    owner = "Seb35";
> +    repo = "git-cache";
> +    rev = "354f661e40b358c5916c06957bd6b2c65426f452";
> +    sha256 = "sha256-V7rQOy+s9Lzdc+RTA2QGPfyavw4De/qQ+tWrzYtO2qA=";

```suggestion
    hash = "sha256-V7rQOy+s9Lzdc+RTA2QGPfyavw4De/qQ+tWrzYtO2qA=";
```
