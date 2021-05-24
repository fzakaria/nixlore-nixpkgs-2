From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bozohttpd: init
Date: Mon, 24 May 2021 01:59:37 +0000
Message-ID: <124210.rc637642786@nixpkgs.nixlore.dev>
In-Reply-To: <124210.rc637642221@nixpkgs.nixlore.dev>
References: <124210@nixpkgs.nixlore.dev> <124210.rc637642221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124210#discussion_r637642786
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/bozohttpd/default.nix b/pkgs/servers/http/bozohttpd/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +      virtual hosting support, as well as multiple IP-based servers on a
> +      single machine. It is capable of servicing pages via the IPv6 protocol.
> +      It has SSL support. It has no configuration file by design.
> +    '';
> +    homepage = "http://www.eterna.com.au/bozohttpd/";
> +    changelog = "http://www.eterna.com.au/bozohttpd/CHANGES";
> +    license = licenses.bsd2;
> +    maintainers = [ maintainers.embr ];

They did.
