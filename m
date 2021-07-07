From: "musfay" <musfay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnd-tools: init at unstable-2021-02-18
Date: Wed, 07 Jul 2021 19:44:18 +0000
Message-ID: <129496.rc665658897@nixpkgs.nixlore.dev>
In-Reply-To: <129496.patch.d048338e951f@nixpkgs.nixlore.dev>
References: <129496@nixpkgs.nixlore.dev> <129496.patch.d048338e951f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129496#discussion_r665658897
X-GitHub-Login: musfay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dnd-tools/default.nix b/pkgs/applications/misc/dnd-tools/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "dnd-tools";
> +  version = "baefb9e";
> +
> +  src = fetchFromGitHub {
> +    owner = "savagezen";
> +    repo = "dnd-tools";

```suggestion
    repo = pname;
```
