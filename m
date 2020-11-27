From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gojsontoyaml: init at unstable-2020-06-02
Date: Fri, 27 Nov 2020 19:41:36 +0000
Message-ID: <102129.rc531743503@nixpkgs.nixlore.dev>
In-Reply-To: <102129.rc531181774@nixpkgs.nixlore.dev>
References: <102129@nixpkgs.nixlore.dev> <102129.rc531181774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102129#discussion_r531743503
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gojsontoyaml/default.nix b/pkgs/development/tools/gojsontoyaml/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  vendorSha256 = null;
> +
> +  meta = with stdenv.lib; {
> +    description = "Simply tool to convert json to yaml written in Go";
> +    homepage = "https://github.com/brancz/gojsontoyaml";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.bryanasdev000 ];
> +    platforms = platforms.linux;

Ok,I left it at that because it is the only platform I have to test. If that's the way, I have some other packages to change too.
I'll do a push soon.
