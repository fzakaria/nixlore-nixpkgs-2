From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/gitea: reconcile module requirements for forgejo
Date: Sat, 22 Jul 2023 18:14:09 +0000
Message-ID: <244866.c1646642825@nixpkgs.nixlore.dev>
In-Reply-To: <244866@nixpkgs.nixlore.dev>
References: <244866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244866#issuecomment-1646642825
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bendlas fwiw forgejo doesn't describe itself as a fork anymore, but rather "built on top of Gitea", and while they have contributed some bug fixes, they have let the Gitea team that there are many parts that they won't be contributing upstream, but rather "we are welcome to port it ourselves", which is already possible via the license, and would require us to track a wholly separate project.
