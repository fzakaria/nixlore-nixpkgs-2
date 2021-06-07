From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: Parse as CommonMark
Date: Mon, 07 Jun 2021 02:48:41 +0000
Message-ID: <125838.rc646239464@nixpkgs.nixlore.dev>
In-Reply-To: <125838.rc646237238@nixpkgs.nixlore.dev>
References: <125838@nixpkgs.nixlore.dev> <125838.rc646237238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125838#discussion_r646239464
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1384,7 +1391,7 @@ If you want to create a Python environment for development, then the recommended
>  method is to use `nix-shell`, either with or without the `python.buildEnv`
>  function.
>  
> -### How to consume Python modules using pip in a virtual environment like I am used to on other Operating Systems?
> +### How to consume Python modules using pip in a virtual environment like I am used to on other Operating Systems? {#how-to-consume-python-modules-using-pip-in-a-virtual-environment-like-i-am-used-to-on-other-operating-systems}

Yeah, initially I wanted to comb up the anchors but in the end I decided against it as it was too much work, the PR was already too big and it might break someone’s link.
