From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coq_8_14: init at 8.14+rc1
Date: Fri, 01 Oct 2021 19:17:11 +0000
Message-ID: <138274.c932489381@nixpkgs.nixlore.dev>
In-Reply-To: <138274@nixpkgs.nixlore.dev>
References: <138274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138274#issuecomment-932489381
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, it's actually not a Nix version problem. I have been able to reproduce the problem observed here in the GitHub Actions CI with Nix 2.3.15. See https://github.com/Zimmi48/coq-nix-toolbox/runs/3771003867?check_suite_focus=true (not explicitly pinned) and https://github.com/Zimmi48/coq-nix-toolbox/runs/3770951230?check_suite_focus=true (explicitly pinned).
Now, what I don't understand is what is the difference that made `/nix/store/sq9wmdfqyppqbhzfrhqv1sc7i03a8f1q-coq-8.14+rc1.drv` build successfully in https://github.com/coq-community/coq-nix-toolbox/runs/3730072982?check_suite_focus=true but consistently fail in other runs (like the two linked above).
