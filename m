From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feed2imap-go: init at 1.6.0
Date: Sun, 16 Apr 2023 14:40:40 +0000
Message-ID: <222690.rc1167957156@nixpkgs.nixlore.dev>
In-Reply-To: <222690.patch.ecb528d66387@nixpkgs.nixlore.dev>
References: <222690@nixpkgs.nixlore.dev> <222690.patch.ecb528d66387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222690#discussion_r1167957156
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/feedreaders/feed2imap-go/default.nix b/pkgs/applications/networking/feedreaders/feed2imap-go/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    mv $out/bin/print-cache $out/libexec
> +  '';
> +
> +  meta = with lib; {
> +    description = "Uploads rss feeds as e-mails onto an IMAP server";
> +    homepage = "https://github.com/Necoro/feed2imap-go";
> +    license = licenses.gpl2;
> +    platforms = platforms.linux;

this seems like it is pure go, so it should work on darwin, too and we can just delete this line
