From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages: recurse into all ocamlPackages sets
Date: Fri, 19 Mar 2021 08:13:31 +0000
Message-ID: <115246.r616148574@nixpkgs.nixlore.dev>
In-Reply-To: <115246@nixpkgs.nixlore.dev>
References: <115246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115246#pullrequestreview-616148574
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Cool! The white-list stuff is indeed not ideal. It would be nice to be able to tell hydra: “don’t build this unless it is a dependency of a package you have to build”.

Reviewed-by: vbgl <vbgl@users.noreply.github.com>
