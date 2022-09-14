From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tncattach: init at 0.1.9
Date: Wed, 14 Sep 2022 11:10:07 +0000
Message-ID: <191103.rc970665923@nixpkgs.nixlore.dev>
In-Reply-To: <191103.patch.7333590cb818@nixpkgs.nixlore.dev>
References: <191103@nixpkgs.nixlore.dev> <191103.patch.7333590cb818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191103#discussion_r970665923
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/tncattach/default.nix b/pkgs/applications/radio/tncattach/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Attach KISS TNC devices as network interfaces";
> +    homepage = "https://github.com/markqvist/tncattach";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ sarcasticadmin ];
> +    platforms = platforms.unix;

```suggestion
    platforms = platforms.linux;
```
From README:
> Attach KISS TNC devices as network interfaces in Linux.

So, I guess it's only for linux. Correct me if I'm wrong.
