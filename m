From: "hexchen" <hexchen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/docker: docker: switch to pname+version
Date: Sun, 25 Sep 2022 13:02:30 +0000
Message-ID: <188396.c1257189914@nixpkgs.nixlore.dev>
In-Reply-To: <188396@nixpkgs.nixlore.dev>
References: <188396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188396#issuecomment-1257189914
X-GitHub-Login: hexchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR breaks the ability to override parts of docker, like moby or docker-containerd. I recommend 22221a40d40e936487196d6bc1f0671e5ce8c1eb be reverted, or the inherits to be readded.
