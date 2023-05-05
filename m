From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] stdenv: begin work on 256b bootstrap i.e. Trusting Trust
Date: Fri, 05 May 2023 07:20:00 +0000
Message-ID: <227914.rc1185772170@nixpkgs.nixlore.dev>
In-Reply-To: <227914.patch.5d423c3ac081@nixpkgs.nixlore.dev>
References: <227914@nixpkgs.nixlore.dev> <227914.patch.5d423c3ac081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227914#discussion_r1185772170
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/mescc-tools/build.kaem b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/mescc-tools/build.kaem
> @@ -0,0 +1,204 @@
> [...]
> +  -f ./cc_spawn_patched.c \
> +  -f ${src}/M2-Mesoplanet/cc_core.c \
> +  -f ${src}/M2-Mesoplanet/cc_macro.c \
> +  -f ./cc_patched.c \
> +  --debug \
> +  -o ./M2-Mesoplanet-1.M1
> +
> +${blood-elf-0} ${ENDIAN_FLAG} ${BLOOD_FLAG} -f ./M2-Mesoplanet-1.M1 -o ./M2-Mesoplanet-1-footer.M1

Can somebody please explain to me why it's called *blood-elf*?  I've figured out all the other bizzare names (kaem, M2-Planet, MES) but this one still eludes me.
