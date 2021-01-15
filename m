From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darkhttpd service: chroot option
Date: Fri, 15 Jan 2021 20:21:47 +0000
Message-ID: <103991.c761177987@nixpkgs.nixlore.dev>
In-Reply-To: <103991@nixpkgs.nixlore.dev>
References: <103991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103991#issuecomment-761177987
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@80aff123-9163-4f3e-a93d-4a2f35af9be1 no problem - I wouldn't stand in the way of someone adding some flexibility to this module :smile:. We could ping the module author if you are keen on proceeding and I'm pretty sure they would be happy to accept a change like that :+1: 

The obstacle this PR has, though, is that I don't believe this would even work as-is. You need capabilities to call `chroot`, which `darkhttpd` tries to do if the `--chroot` flag is passed. Did you test this?
