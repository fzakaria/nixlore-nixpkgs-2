From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] OpenStack: init several clients
Date: Tue, 14 Sep 2021 23:37:10 +0000
Message-ID: <137838.rc708731981@nixpkgs.nixlore.dev>
In-Reply-To: <137838.patch.0379ff190e3a@nixpkgs.nixlore.dev>
References: <137838@nixpkgs.nixlore.dev> <137838.patch.0379ff190e3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137838#discussion_r708731981
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-glanceclient/default.nix b/pkgs/development/python-modules/python-glanceclient/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  '';
> +
> +  pythonImportsCheck = [ "glanceclient" ];
> +
> +  meta = with lib; {
> +    description = "Python bindings for the OpenStack Images API";
> +    downloadPage = "https://github.com/openstack/python-glanceclient/";
> +    homepage = "https://docs.openstack.org/python-glanceclient/latest/";

Just set the homepage to the GitHub URL so that we can easily find the code. Openstack is so complex that you will know where to find the right docs for your deployment anyway.
