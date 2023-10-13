From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] puredata: upgrade to 0.54-0 and enable darwin
Date: Fri, 13 Oct 2023 23:31:17 +0000
Message-ID: <230569.rc1358956893@nixpkgs.nixlore.dev>
In-Reply-To: <230569.patch.6e8611a7bc9f@nixpkgs.nixlore.dev>
References: <230569@nixpkgs.nixlore.dev> <230569.patch.6e8611a7bc9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230569#discussion_r1358956893
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/puredata/default.nix b/pkgs/applications/audio/puredata/default.nix
> @@ -1,38 +1,61 @@
> [...]
>      description = ''A real-time graphical programming environment for
>                      audio, video, and graphical processing'';
>      homepage = "http://puredata.info";
>      license = licenses.bsd3;
> -    platforms = platforms.linux;
> -    maintainers = [ maintainers.goibhniu ];
> +    platforms = platforms.linux ++ platforms.darwin;
> +    maintainers = [ maintainers.goibhniu maintainers.carlthome ];

```suggestion
    maintainers = with maintainers; [ goibhniu carlthome ];
```
