From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Docs/fix attrsets
Date: Thu, 22 Dec 2022 20:39:50 +0000
Message-ID: <207227.c1363322519@nixpkgs.nixlore.dev>
In-Reply-To: <207227@nixpkgs.nixlore.dev>
References: <207227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207227#issuecomment-1363322519
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not directly related to this PR, but: 

Maybe we could make the lib.types.* consistent with that "conventional mix; type comments"
currently `nixosOptionsDoc` prints the `description` field. (e.g. "null or (list of string)" ) which is inconsistent with the type comments. (for nixos module system - mkOption)
I don't know if anyone depends on the output of `nixosOptionsDoc` type field. But I'd like to have consistent typings in all places that can be used to generate e.g. docs / can be used from additional Tools. (like noogle)
