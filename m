From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pycmarkgfm: init at v1.0.1
Date: Sun, 25 Oct 2020 18:01:12 +0000
Message-ID: <101672.rc511628754@nixpkgs.nixlore.dev>
In-Reply-To: <101672.patch.944e59be778b@nixpkgs.nixlore.dev>
References: <101672@nixpkgs.nixlore.dev> <101672.patch.944e59be778b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101672#discussion_r511628754
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycmarkgfm/default.nix b/pkgs/development/python-modules/pycmarkgfm/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    sha256 = "0wkbbma214f927ikn3cijxsrzkmm5cqz1x4fimrwx9s2wfphj250";
> +  };
> +
> +  propagatedBuildInputs = [ cffi ];
> +
> +  checkInputs = [ pytest ];
> +  checkPhase = ''
> +    pytest tests

Can you use pytestCheckHook? For a rather complete example you can look at https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/home-assistant/default.nix#L161.
