From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgtkflow: split into 3 separate derivations
Date: Sun, 02 Oct 2022 00:01:36 +0000
Message-ID: <193697.c1264511339@nixpkgs.nixlore.dev>
In-Reply-To: <193697@nixpkgs.nixlore.dev>
References: <193697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193697#issuecomment-1264511339
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good, would be nice to add `outputs = [ "out" "dev" "devdoc" ];` between `version` and `src` to have it include the API docs. (Otherwise the valadoc files will be cleaned up.)
