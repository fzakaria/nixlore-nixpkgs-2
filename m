From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Pin actions to a full length commit SHA
Date: Sun, 03 Oct 2021 07:34:17 +0000
Message-ID: <140301.c932881169@nixpkgs.nixlore.dev>
In-Reply-To: <140301@nixpkgs.nixlore.dev>
References: <140301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140301#issuecomment-932881169
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If our threat model is that we don't trust certain actions, should we than not have those action at all?
I don't think it is feasible to fully review the code of all extensions on every update - I don't know how sha refs would improve this aspect. I think we could improve security if we pin to patch level and than monitor if tags changes without a patch level bump.
