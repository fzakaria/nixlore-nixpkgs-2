From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ryujinx: 1.1.223 -> 1.1.248
Date: Fri, 02 Sep 2022 17:13:53 +0000
Message-ID: <187942.c1235735558@nixpkgs.nixlore.dev>
In-Reply-To: <187942@nixpkgs.nixlore.dev>
References: <187942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187942#issuecomment-1235735558
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not exactly sure what you mean. The only phases we override are `preInstall` and `postFixup`, which look to be ordered correctly.

Or do you mean attributes effecting those phases like `doCheck` and `patches`?
