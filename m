From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python2Packages.google_resumable_media: fix tests
Date: Sun, 13 Sep 2020 16:47:51 +0000
Message-ID: <97768.rc487551316@nixpkgs.nixlore.dev>
In-Reply-To: <97768.patch.31a92dc31b5f@nixpkgs.nixlore.dev>
References: <97768@nixpkgs.nixlore.dev> <97768.patch.31a92dc31b5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97768#discussion_r487551316
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-crc32c/default.nix b/pkgs/development/python-modules/google-crc32c/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  version = "1.0.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "lDm5YLbs2EdVdnXRMPw2Jtdiv1NdpZXCCmlJpwX7Pq4=";
> +  };
> +
> +  buildInputs = [ pkgs.crc32c  ];

```suggestion
  buildInputs = [ crc32c  ];
```
