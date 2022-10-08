From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electrum: make compatible with protobuf 4+
Date: Sat, 08 Oct 2022 08:59:10 +0000
Message-ID: <194112.c1272271224@nixpkgs.nixlore.dev>
In-Reply-To: <194112@nixpkgs.nixlore.dev>
References: <194112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194112#issuecomment-1272271224
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doesn't is just hide the existing issue? It's intentional to mark as not supporting protobuf 4. https://github.com/spesmilo/electrum/issues/7922

Not really. Upstream wants to keep old pb2.py file to support older protobuf. We regenerate the pb2.py file to new version, because we don't care about older protobuf.
