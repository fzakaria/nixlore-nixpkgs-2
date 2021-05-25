From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bozohttpd: init
Date: Tue, 25 May 2021 12:52:21 +0000
Message-ID: <124210.rc638758056@nixpkgs.nixlore.dev>
In-Reply-To: <124210.rc637642221@nixpkgs.nixlore.dev>
References: <124210@nixpkgs.nixlore.dev> <124210.rc637642221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124210#discussion_r638758056
X-GitHub-Login: SuperSandro2000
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

> I think it's safe to assume in a new package with one maintainer listed, that that's the person submitting the PR.

It already happened multiple times that newcomers copied files from another package and forgot to change the maintainer field. Just making sure that isn't happening.

> In fact, you can tell very easily that that's the case, because OfBorg has added the "by: package mantainer" label here.

Good reminder. Totally forgot about that.

> It is my display name on github, and also my name.

Maybe I got trolled by GitHubs UI. Don't know anymore.
