From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notes: init at 2.2.0
Date: Mon, 10 Apr 2023 23:34:51 +0000
Message-ID: <223554.rc1162168004@nixpkgs.nixlore.dev>
In-Reply-To: <223554.patch.516ca7d8a332@nixpkgs.nixlore.dev>
References: <223554@nixpkgs.nixlore.dev> <223554.patch.516ca7d8a332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223554#discussion_r1162168004
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/notes/default.nix b/pkgs/applications/office/notes/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  buildInputs = [
> +    qtbase
> +  ];
> +
> +  meta = with lib; {
> +    description = "A fast and beautiful note-taking app";
> +    homepage = "https://www.get-notes.com";

```suggestion
    homepage = "https://www.get-notes.com";
    downloadPage = "https://github.com/nuttyartist/notes";
```
