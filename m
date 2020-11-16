From: "DianaOlympos" <DianaOlympos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir_1_6: remove
Date: Mon, 16 Nov 2020 14:01:28 +0000
Message-ID: <98649.c728067158@nixpkgs.nixlore.dev>
In-Reply-To: <98649@nixpkgs.nixlore.dev>
References: <98649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98649#issuecomment-728067158
X-GitHub-Login: DianaOlympos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, so i got hit today by the fact that on nixos-20.09 we allow erlang 23, but also have not put this patch in nixos-20.09. and rebar does not compile for all kind of broken reasons

Would it be possible to merge this in 20.09 too. I know it means we lose 1.6 which would need a patchnote, but this is an old version not supported anymore and this break everyone trying to run elixir on otp23 on 20.09, which we allowed
