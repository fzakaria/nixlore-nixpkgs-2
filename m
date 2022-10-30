From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tayga: init
Date: Sun, 30 Oct 2022 07:48:04 +0000
Message-ID: <195735.c1296153954@nixpkgs.nixlore.dev>
In-Reply-To: <195735@nixpkgs.nixlore.dev>
References: <195735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195735#issuecomment-1296153954
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still confused by the useNetworkd part, why can't we keep only the generic implementation. In case you are not aware, the networking options have two underlying implementations, the legacy script based one and the new networked based one, which can be selected by setting `networking.useNetworkd` without requiring modules to use networkd explicitly.
