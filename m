From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Move CompCert into coqPackages.
Date: Thu, 10 Jun 2021 18:37:51 +0000
Message-ID: <126214.c858888250@nixpkgs.nixlore.dev>
In-Reply-To: <126214@nixpkgs.nixlore.dev>
References: <126214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126214#issuecomment-858888250
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An alternative is just to remove the currently broken versions (CompCert 3.7 and VST 2.6). This is what the last commit in this PR does. This means that VST is no longer available for Coq < 8.12. Currently testing at https://github.com/coq-community/coq-nix-toolbox/pull/35.
