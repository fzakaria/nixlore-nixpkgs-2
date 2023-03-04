From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "noto-fonts-cjk: switch back to variable font"
Date: Sat, 04 Mar 2023 08:29:58 +0000
Message-ID: <205641.c1454664098@nixpkgs.nixlore.dev>
In-Reply-To: <205641@nixpkgs.nixlore.dev>
References: <205641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205641#issuecomment-1454664098
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made a nixos test to reproduce my CJK font weight issue. But currently it can only by checked by eyeballing. Not sure if there's an automatic way to assert the rendered weight.
https://gist.github.com/oxalica/8136992ba1fd5a08b6e417d653046d78

This PR does fix my issue. And maybe it's good to also include the test here.
