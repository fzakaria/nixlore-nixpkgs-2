From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: fix succeedOnFailure
Date: Tue, 15 Nov 2022 07:15:01 +0000
Message-ID: <200917.c1314874854@nixpkgs.nixlore.dev>
In-Reply-To: <200917@nixpkgs.nixlore.dev>
References: <200917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200917#issuecomment-1314874854
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth thanks for adding a test. One note: Due to the nature of `succeedOnFailure` this test might show up on hydra as failed, which might be confusing. I'm not quite sure how to address that though.
