From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] singularity: 3.6.2 -> 3.6.4
Date: Wed, 21 Oct 2020 21:16:15 +0000
Message-ID: <100896.c713882393@nixpkgs.nixlore.dev>
In-Reply-To: <100896@nixpkgs.nixlore.dev>
References: <100896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100896#issuecomment-713882393
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, the tarball includes the vendored go modules but a clone does not. I have tried producing a build from the git clone, but I ran into issues as singularity uses a custom build system instead of the usual go infrastructure.
