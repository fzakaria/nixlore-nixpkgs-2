From: "m-a-t" <m-a-t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mill: removing MILL_VERSION variable
Date: Fri, 13 Nov 2020 22:14:41 +0000
Message-ID: <103736.c727062280@nixpkgs.nixlore.dev>
In-Reply-To: <103736@nixpkgs.nixlore.dev>
References: <103736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103736#issuecomment-727062280
X-GitHub-Login: m-a-t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The .mill-wrapped script will call the installed mill version (given by ${version}) by default, there is no replacement necessary for the deleted line.
Removing this line was requested by me, as it allows to use a different mill version as explained in http://www.lihaoyi.com/mill/#overriding-mill-versions

@scalavision You can even override mill version to be a version you never downloaded before, mill will automatically fetch it.

I tested it locally and I would be happy if this could be merged.
