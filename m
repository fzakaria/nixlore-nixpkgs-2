From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jupyterlab_server: fix build on darwin
Date: Tue, 19 Jul 2022 14:00:33 +0000
Message-ID: <181426.c1189091604@nixpkgs.nixlore.dev>
In-Reply-To: <181426@nixpkgs.nixlore.dev>
References: <181426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181426#issuecomment-1189091604
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this should be backported, right? Or Darwin users on 22.05 will be left without Jupyter.

Maybe together with #181547 and #181493.
