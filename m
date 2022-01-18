From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pdfstudioviewer: init at 2021.1.2
Date: Tue, 18 Jan 2022 09:23:12 +0000
Message-ID: <155146.rc786555732@nixpkgs.nixlore.dev>
In-Reply-To: <155146.rc786335530@nixpkgs.nixlore.dev>
References: <155146@nixpkgs.nixlore.dev> <155146.rc786335530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155146#discussion_r786555732
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pdfstudioviewer/default.nix b/pkgs/applications/misc/pdfstudioviewer/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +      jar_file=`echo "$pfile" | awk '{ print substr($0,1,length($0)-5) }'`
> +      unpack200 -r "$pfile" "$jar_file"
> +    done
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

Wow, never heard about mainProgram...
