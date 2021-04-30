From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rich: make `ipywidgets` dependency optional
Date: Fri, 30 Apr 2021 17:42:00 +0000
Message-ID: <121243.c830254509@nixpkgs.nixlore.dev>
In-Reply-To: <121243@nixpkgs.nixlore.dev>
References: <121243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121243#issuecomment-830254509
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing a basic check it does appear that the sole difference is in `nix-support/propagated-build-inputs` (apart from presumably the file path embedded in the `pyc` files).

Should also see whether there are any conditional ipywidgets-related tests we'd be missing out on by not even including this in `checkInputs`.
