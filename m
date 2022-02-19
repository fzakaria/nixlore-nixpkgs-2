From: "jrpotter" <jrpotter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gremlin-server: init at 3.5.2
Date: Sat, 19 Feb 2022 11:15:48 +0000
Message-ID: <160452.rc810479267@nixpkgs.nixlore.dev>
In-Reply-To: <160452.rc810473555@nixpkgs.nixlore.dev>
References: <160452@nixpkgs.nixlore.dev> <160452.rc810473555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160452#discussion_r810479267
X-GitHub-Login: jrpotter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gremlin-server/default.nix b/pkgs/applications/misc/gremlin-server/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://tinkerpop.apache.org/";
> +    description = "Server of the Apache TinkerPop graph computing framework";
> +    license = licenses.asl20;
> +    maintainers = [ maintainers.lewo ];

Absolutely. Along with the checks above, also ran the `maintainers/scripts/check-maintainer-github-handles.sh` for my own username.
