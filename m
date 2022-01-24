From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groestlcoin_hash: init at 1.0.1
Date: Mon, 24 Jan 2022 16:18:04 +0000
Message-ID: <156497.c1020275507@nixpkgs.nixlore.dev>
In-Reply-To: <156497@nixpkgs.nixlore.dev>
References: <156497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156497#issuecomment-1020275507
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Its asking for the SRI hash it seems. After reading on https://nixos.wiki/wiki/Nix_Hash im unsure what is the correct syntax:
> 
> `sha256 = "sha256-Nkco8ZA0rJaT9Mx4NIcptMvzd4h0BsRn2+gomdesirg=";`
> 
> or
> 
> `hash = "sha256-Nkco8ZA0rJaT9Mx4NIcptMvzd4h0BsRn2+gomdesirg=";`

`sha256` is fine, that's consistent with the rest of nixpkgs. I believe there's plans to switch to `hash`. so you could use that as well. It doesn't really matter. `nixpkgs-review` now runs fine :+1: 


Also, could you add [`pythonImportsCheck`](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonimportscheck-using-pythonimportscheck)? Missed that before
