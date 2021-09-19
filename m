From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coq_8_14: init at 8.14+rc1
Date: Sun, 19 Sep 2021 14:03:46 +0000
Message-ID: <138274.c922479207@nixpkgs.nixlore.dev>
In-Reply-To: <138274@nixpkgs.nixlore.dev>
References: <138274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138274#issuecomment-922479207
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIUC the only blocking thing to merge this PR would be to understand the CI failure, but despite the failure being reproducible on ofborg runs, it is truly incomprehensible since it never occurred while building locally or on the coq-nix-toolbox CI (and I have checked that the derivations being built are the same). Are there some known outside parameters that can influence how a derivation is built? I believe that my initial build was sandboxed as it ran on my NixOS machine.
