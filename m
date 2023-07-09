From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Integration Test Driver: Improve documentation, Sync Docs with Code docstrings
Date: Sun, 09 Jul 2023 11:56:19 +0000
Message-ID: <242135.rc1257468974@nixpkgs.nixlore.dev>
In-Reply-To: <242135.patch.846ad444c722@nixpkgs.nixlore.dev>
References: <242135@nixpkgs.nixlore.dev> <242135.patch.846ad444c722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242135#discussion_r1257468974
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/machine.py b/nixos/lib/test-driver/test_driver/machine.py
> @@ -416,6 +416,11 @@ def wait_for_monitor_prompt(self) -> str:
>          return answer
>  
>      def send_monitor_command(self, command: str) -> str:
> +        """
> +        Send a command to the QEMU monitor. This is rarely used, but allows
> +        doing stuff such as attaching virtual USB disks to a running
> +        machine.

```suggestion
        Send a command to the QEMU monitor. This allows attaching
         virtual USB disks to a running machine, among other things.
```
