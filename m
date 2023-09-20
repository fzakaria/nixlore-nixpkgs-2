From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Systemd stage 1 testing backdoor
Date: Wed, 20 Sep 2023 16:15:06 +0000
Message-ID: <256226.rc1331887572@nixpkgs.nixlore.dev>
In-Reply-To: <256226.rc1331011273@nixpkgs.nixlore.dev>
References: <256226@nixpkgs.nixlore.dev> <256226.rc1331011273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256226#discussion_r1331887572
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/machine.py b/nixos/lib/test-driver/test_driver/machine.py
> @@ -1236,3 +1236,14 @@ def release(self) -> None:
>      def run_callbacks(self) -> None:
>          for callback in self.callbacks:
>              callback()
> +
> +    def switch_root(self) -> None:

For example, I recently did [this hacky thing](https://github.com/NixOS/nixpkgs/pull/251290/commits/1f845ebc343350c18e9d292c6999174b9c63fad2#diff-83c9f1bf18c273c33a829e698243902f47c958e5c08e6df69863a08bacb46fc2R33-R38) twice. It looks like this backdoor will be better.
