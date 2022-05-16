From: "miallo" <miallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos:nixos-rebuild: allow switching to a specific generation number
Date: Mon, 16 May 2022 08:05:05 +0000
Message-ID: <105910.rc873436856@nixpkgs.nixlore.dev>
In-Reply-To: <105910.rc873344326@nixpkgs.nixlore.dev>
References: <105910@nixpkgs.nixlore.dev> <105910.rc873344326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105910#discussion_r873436856
X-GitHub-Login: miallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/man-nixos-version.xml b/nixos/doc/manual/man-nixos-version.xml
> @@ -21,6 +21,10 @@
>      <option>--revision</option>
>     </arg>
> 
> +   <arg>
> +    <option>--configurationRevision</option>

Yes - also with almost all other cli tools. `@configurationRevision@` must have put me on the wrong path here ^^
