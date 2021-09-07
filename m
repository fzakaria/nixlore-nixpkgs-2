From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R: command not found when building R program
Date: Tue, 07 Sep 2021 01:54:25 +0000
Message-ID: <132877.c913933739@nixpkgs.nixlore.dev>
In-Reply-To: <132877@nixpkgs.nixlore.dev>
References: <132877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132877#issuecomment-913933739
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The flake looks ok to me, I think you just want to set `propagatedBuildInputs` rather than `buildInputs`.
