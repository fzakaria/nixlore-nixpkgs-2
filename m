From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tmux-thumbs: init at 0.7.1
Date: Mon, 28 Feb 2022 22:08:23 +0000
Message-ID: <162121.rc816287913@nixpkgs.nixlore.dev>
In-Reply-To: <162121.patch.3dc0287de026@nixpkgs.nixlore.dev>
References: <162121@nixpkgs.nixlore.dev> <162121.patch.3dc0287de026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162121#discussion_r816287913
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/thumbs/default.nix b/pkgs/tools/misc/thumbs/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    substituteInPlace src/swapper.rs --replace '@@thumbs-bin-dir@@' $out/bin
> +  '';
> +  meta = with lib; {
> +    homepage = "https://github.com/fcsonline/tmux-thumbs";
> +    description = "A lightning fast version copy/pasting like vimium/vimperator";
> +    license = licenses.mit;
> +    platforms = platforms.unix;
> +    maintainers = with lib.maintainers; [ ghostbuster91 ];

```suggestion
    maintainers = with maintainers; [ ghostbuster91 ];
```
