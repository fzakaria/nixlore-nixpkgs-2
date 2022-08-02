From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opentabletdriver package crashes due to missing GSettings schema path
Date: Tue, 02 Aug 2022 15:41:19 +0000
Message-ID: <184652.c1202855859@nixpkgs.nixlore.dev>
In-Reply-To: <184652@nixpkgs.nixlore.dev>
References: <184652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184652#issuecomment-1202855859
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I currently cannot test this, but the issue might be because `gtk3` is only in `runtimeDeps`, and not in `buildInputs`.
