From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffsubsync: init at 0.4.25
Date: Mon, 02 Oct 2023 00:39:52 +0000
Message-ID: <258465.rc1342214269@nixpkgs.nixlore.dev>
In-Reply-To: <258465@nixpkgs.nixlore.dev>
References: <258465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258465#discussion_r1342214269
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/ffsubsync/default.nix b/pkgs/tools/video/ffsubsync/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  pythonImportsCheck = [ "ffsubsync" ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/smacke/ffsubsync";
> +    description = "Automagically synchronize subtitles with video";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ Benjamin-L ];

```suggestion
    maintainers = with maintainers; [ Benjamin-L ];
    mainProgram = "ffsubsync";
```
