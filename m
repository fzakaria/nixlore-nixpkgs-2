From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tinyssh: init at 20210601-unstable
Date: Thu, 11 Nov 2021 16:17:47 +0000
Message-ID: <144029.rc747637103@nixpkgs.nixlore.dev>
In-Reply-To: <144029.patch.005a4a1704f3@nixpkgs.nixlore.dev>
References: <144029@nixpkgs.nixlore.dev> <144029.patch.005a4a1704f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144029#discussion_r747637103
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/tinyssh/default.nix b/pkgs/tools/networking/tinyssh/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    sha256 = "sha256-+THoPiD6dW5ZuiQmmLckOJGyjhzdF3qF0DgC51zjGY8=";
> +  };
> +  preConfigure = ''
> +    echo /bin       > conf-bin
> +    echo /share/man > conf-man
> +  '';
> +  DESTDIR = placeholder "out";
> +  meta = with lib; {

```suggestion
  };

  preConfigure = ''
    echo /bin       > conf-bin
    echo /share/man > conf-man
  '';

  DESTDIR = placeholder "out";

  meta = with lib; {
```
