From: "JakDar" <JakDar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zap: 2.7.0 -> 2.10.0
Date: Wed, 17 Feb 2021 18:00:56 +0000
Message-ID: <113164.c780740600@nixpkgs.nixlore.dev>
In-Reply-To: <113164@nixpkgs.nixlore.dev>
References: <113164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113164#issuecomment-780740600
X-GitHub-Login: JakDar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed issue with read-only config being copied to `~/.ZAP/config.xml` via copying config  in wrapper script.
I had to add version tag to `config.xml`, because otherwise `zap` would copy base config again as stated [here](https://github.com/zaproxy/zaproxy/blob/267e8156f904d87a103dadcd0778138cfbfe3870/zap/src/main/java/org/parosproxy/paros/Constant.java#L175).
