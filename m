From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/oci-containers: Remove dependency on system.path
Date: Thu, 28 Jan 2021 20:52:14 +0000
Message-ID: <111033.c769383393@nixpkgs.nixlore.dev>
In-Reply-To: <111033@nixpkgs.nixlore.dev>
References: <111033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111033#issuecomment-769383393
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil I replaced `ExecStart` and `ExecStop` with `script` and `preStop`. I don't know how to replace `concatStringsSep` with a string literal though. I think the way it's done currently works very well with optionals and empty lists without leaving gaps in the generated script. But if you have a good proposal I'd be happy to do it.
