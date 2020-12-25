From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mission-planner: init at version 1.3.74
Date: Fri, 25 Dec 2020 14:25:17 +0000
Message-ID: <107545.rc548878708@nixpkgs.nixlore.dev>
In-Reply-To: <107545.rc548755158@nixpkgs.nixlore.dev>
References: <107545@nixpkgs.nixlore.dev> <107545.rc548755158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107545#discussion_r548878708
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/robotics/mission-planner/default.nix b/pkgs/applications/science/robotics/mission-planner/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    do
> +      mono --aot $file
> +    done
> +  '';
> +
> +  installPhase = ''
> +    # create target directoryies
> +    mkdir -p $out/{bin,opt/mission-planner}

I disagree on this one as well, but it likely boils down to personal preference. Is it a pressing issue to you having this changed?
