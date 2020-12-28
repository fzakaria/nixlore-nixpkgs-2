From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When specifying leaveDotGit within fetchFromGitHub, it fails with an error unless fetchSubmodules is also set.
Date: Mon, 28 Dec 2020 16:22:42 +0000
Message-ID: <107556.c751772226@nixpkgs.nixlore.dev>
In-Reply-To: <107556@nixpkgs.nixlore.dev>
References: <107556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107556#issuecomment-751772226
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason why I noticed it is because I was in the process of adding leaveDotGit to a package that (newly) requires this ability to extract the git hash during compilation.  However, if you know of a way to handle this better I'm all ears. (Up to this point, I have just been disabling the inclusion of the git hash from the compile.  But I can't just fake the hash or exclude it anymore, due to server verification.)
