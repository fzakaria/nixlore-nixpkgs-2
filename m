From: "isubasinghe" <isubasinghe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build argo-workflows on aarch64-darwin, falsely complains about missing go.mod file.
Date: Thu, 08 Jun 2023 07:39:59 +0000
Message-ID: <236083.c1582062559@nixpkgs.nixlore.dev>
In-Reply-To: <236083@nixpkgs.nixlore.dev>
References: <236083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236083#issuecomment-1582062559
X-GitHub-Login: isubasinghe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**sigh** 
buildGoModule itself seems to be fine, I am closing this. 
The issue here was that the directory changed in a commit but the src wasn't updated. 
Even though the src wasn't updated, the flake continued to build on my machine probably due to something being cached somewhere.  That is likely the bug not this.
