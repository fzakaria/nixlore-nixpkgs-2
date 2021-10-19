From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uwufetch: init at 1.7
Date: Tue, 19 Oct 2021 12:31:08 +0000
Message-ID: <142123.rc731813831@nixpkgs.nixlore.dev>
In-Reply-To: <142123.patch.a2cd9adfe700@nixpkgs.nixlore.dev>
References: <142123@nixpkgs.nixlore.dev> <142123.patch.a2cd9adfe700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142123#discussion_r731813831
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/uwufetch/default.nix b/pkgs/tools/misc/uwufetch/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "A meme system info tool for Linux";
> +
> +    homepage = "https://github.com/TheDarkBug/uwufetch";
> +
> +    license = licenses.gpl3Plus;

```suggestion
    description = "A meme system info tool for Linux";
    homepage = "https://github.com/TheDarkBug/uwufetch";
    license = licenses.gpl3Plus;
```
