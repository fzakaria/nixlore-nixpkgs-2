From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-manual-mmdoc, nixos-manual-mmdoc: init
Date: Fri, 01 Jan 2021 03:30:23 +0000
Message-ID: <108063.rc550725296@nixpkgs.nixlore.dev>
In-Reply-To: <108063.rc550697090@nixpkgs.nixlore.dev>
References: <108063@nixpkgs.nixlore.dev> <108063.rc550697090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108063#discussion_r550725296
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/minimal-manual.nix b/doc/minimal-manual.nix
> @@ -0,0 +1,41 @@
> [...]
> +      echo "${htmlHead}" >> "$outputFile"
> +      if [ $file != "$src/toc.md" ]; then
> +        echo "$toc" >> "$outputFile"
> +      fi
> +      echo "<section>" >> "$outputFile"
> +      cat "$file" | ${cmd} >> "$outputFile"
> +      echo "</section>" >> "$outputFile"
> +      echo "${htmlFoot}" >> "$outputFile"

Yep, it did, thanks.
