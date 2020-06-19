From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] test-driver.py: delete VM state directory after test run
Date: Fri, 19 Jun 2020 09:12:20 +0000
Message-ID: <91046.rc442724894@nixpkgs.nixlore.dev>
In-Reply-To: <91046.patch.7e7aa529d949@nixpkgs.nixlore.dev>
References: <91046@nixpkgs.nixlore.dev> <91046.patch.7e7aa529d949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91046#discussion_r442724894
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -751,6 +752,10 @@ def process_serial_output() -> None:
>  
>          self.log("QEMU running (pid {})".format(self.pid))
>  
> +    def cleanup_statedir(self) -> None:
> +        self.log("Delete the VM state directory.")

nitpicking: 
```suggestion
        self.log("delete the VM state directory")
```
