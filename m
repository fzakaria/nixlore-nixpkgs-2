From: "rafal1137" <rafal1137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: etlegacy
Date: Wed, 22 Mar 2023 15:37:22 +0000
Message-ID: <101187.c1479795478@nixpkgs.nixlore.dev>
In-Reply-To: <101187@nixpkgs.nixlore.dev>
References: <101187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101187#issuecomment-1479795478
X-GitHub-Login: rafal1137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@BrechtSerckx @asbachb @ashleyghooper 
Added those 2 in etlegacy*.nix files
```nix
shellHook = ''
      export SOURCE_DATE_EPOCH=$(date +%s)
      export CI="true"
    '';
````

Those 2 should fix issue with correct compile date and naming scheme to build non `-dirty` package
But it does not
Am I doing something wrong ? :D
