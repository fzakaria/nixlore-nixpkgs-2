From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: add `attrArgName`
Date: Wed, 15 Jun 2022 11:34:20 +0000
Message-ID: <177576.c1156359061@nixpkgs.nixlore.dev>
In-Reply-To: <177576@nixpkgs.nixlore.dev>
References: <177576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177576#issuecomment-1156359061
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't like this fix. The fact that a duplicate definition error occurs is an implementation detail, so it shouldn't have a user-facing fix. However, the capability of being able to specify the attribute name for "name" seems useful in itself. In fact, this is very similar to this PR and relates to that discussion: https://github.com/NixOS/nixpkgs/pull/97378#issuecomment-832355903
