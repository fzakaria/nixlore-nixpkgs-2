From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Introduce `lib.updateManyAttrsByPath`
Date: Thu, 03 Mar 2022 14:29:33 +0000
Message-ID: <147077.c1058098124@nixpkgs.nixlore.dev>
In-Reply-To: <147077@nixpkgs.nixlore.dev>
References: <147077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147077#issuecomment-1058098124
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, is this doing something that mergePatch can’t? I’ve got an implementation of that here: https://code.tvl.fyi/tree/nix/mergePatch/default.nix?id=4b5271e69851dcbf42794c3a1056a57b80a89041#n1

The advantages about mergePatch are that there is an RFC for it, so I’d expect it to be proven useful in practice.
