From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.openshift: init at 0.12.0
Date: Tue, 20 Apr 2021 16:19:52 +0000
Message-ID: <119960.rc616842950@nixpkgs.nixlore.dev>
In-Reply-To: <119960.patch.b02d4a38d961@nixpkgs.nixlore.dev>
References: <119960@nixpkgs.nixlore.dev> <119960.patch.b02d4a38d961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119960#discussion_r616842950
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openshift/default.nix b/pkgs/development/python-modules/openshift/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Python client for the OpenShift API";
> +    homepage = "https://github.com/openshift/openshift-restclient-python";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ ];

Missing maintainer.
