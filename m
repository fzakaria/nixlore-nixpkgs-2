From: "neosimsim" <neosimsim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] RStudio: 1.4.1717 -> 2022.02.3+492
Date: Fri, 17 Jun 2022 09:57:35 +0000
Message-ID: <177021.rc899968087@nixpkgs.nixlore.dev>
In-Reply-To: <177021.rc895214615@nixpkgs.nixlore.dev>
References: <177021@nixpkgs.nixlore.dev> <177021.rc895214615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177021#discussion_r899968087
X-GitHub-Login: neosimsim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rstudio/use-system-node.patch b/pkgs/applications/editors/rstudio/use-system-node.patch
> @@ -0,0 +1,28 @@
> [...]
> +-   </condition>
> +-
> +-
> +-   <available
> +-      property="node.bin"
> +-      value="/opt/rstudio-tools/dependencies/common/node/${node.version}/bin/node"
> +-      file="/opt/rstudio-tools/dependencies/common/node/${node.version}/bin/node"/>
> ++   <property name="node.bin" value="/usr/bin/node"/>

@MrTarantoga sorry I missed that. In that case I don't understand @turion point.
