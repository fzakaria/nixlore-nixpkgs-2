From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emoji-picker: init at 0.2.0
Date: Tue, 08 Nov 2022 02:27:26 +0000
Message-ID: <200068.rc1016083119@nixpkgs.nixlore.dev>
In-Reply-To: <200068.rc1016044865@nixpkgs.nixlore.dev>
References: <200068@nixpkgs.nixlore.dev> <200068.rc1016044865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200068#discussion_r1016083119
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/emoji-picker/default.nix b/pkgs/applications/misc/emoji-picker/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  vendorHash = "sha256-NT7dPMalXpTDaC3R5zWoA7xj6TvTahfo+hIZ2hRPjJg=";
> +
> +  meta = with lib; {
> +    description = "A CLI Emoji Picker";
> +    homepage = "https://github.com/bcongdon/ep";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ urandom ];
> +    mainProgram = "ep";

went ahead and found the bug, added a patch, and made an upstream change request
