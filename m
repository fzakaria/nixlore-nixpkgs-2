From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coltrane: init at 4.1.1
Date: Sun, 07 May 2023 13:46:59 +0000
Message-ID: <220825.rc1186856674@nixpkgs.nixlore.dev>
In-Reply-To: <220825.patch.38325c8b4a88@nixpkgs.nixlore.dev>
References: <220825@nixpkgs.nixlore.dev> <220825.patch.38325c8b4a88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220825#discussion_r1186856674
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/coltrane/default.nix b/pkgs/applications/misc/coltrane/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    longDescription = ''
> +      coltrane allows to search for Notes, Chords, Scales for
> +      guitar, bass, piano and ukelele
> +    '';
> +    license = licenses.mit;
> +  };
> +
> +  passthru.updateScript = bundlerUpdateScript pname;

```suggestion
  passthru.updateScript = bundlerUpdateScript pname;

  meta = with lib; {
    homepage = "https://github.com/pedrozath/coltrane";
    description = "A music calculation library/CLI";
    longDescription = ''
      coltrane allows to search for Notes, Chords, Scales for
      guitar, bass, piano and ukelele
    '';
    license = licenses.mit;
  };
```
meta should be last according to the contributing guide
