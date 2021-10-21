From: "Jakobu5" <Jakobu5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nzyme: init at 1.1.1
Date: Thu, 21 Oct 2021 13:41:25 +0000
Message-ID: <141480.rc733690308@nixpkgs.nixlore.dev>
In-Reply-To: <141480.rc731846422@nixpkgs.nixlore.dev>
References: <141480@nixpkgs.nixlore.dev> <141480.rc731846422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141480#discussion_r733690308
X-GitHub-Login: Jakobu5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/nzyme/builder.sh b/pkgs/servers/web-apps/nzyme/builder.sh
> @@ -0,0 +1,13 @@
> [...]
> +cp $jar $out/share/java/nzyme.jar
> +
> +mkdir -p $out/bin
> +cat > $out/bin/nzyme <<EOF
> +#! $SHELL -e
> +exec $jre/bin/java -jar $out/share/java/nzyme.jar --config-file \$1
> +EOF
> +chmod +x $out/bin/nzyme

done with 7afe546.
