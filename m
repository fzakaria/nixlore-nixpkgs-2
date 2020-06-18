From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] test-driver.py: delete VM state directory after test run
Date: Thu, 18 Jun 2020 16:41:16 +0000
Message-ID: <91046.rc442361019@nixpkgs.nixlore.dev>
In-Reply-To: <91046.patch.7e7aa529d949@nixpkgs.nixlore.dev>
References: <91046@nixpkgs.nixlore.dev> <91046.patch.7e7aa529d949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91046#discussion_r442361019
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/running-nixos-tests-interactively.xml b/nixos/doc/manual/development/running-nixos-tests-interactively.xml
> @@ -33,12 +29,14 @@ starting VDE switch for network 1
> [...]
>   </para>
> 
>   <para>
> -  The machine state is kept across VM restarts in
> -  <filename>/tmp/vm-state-</filename><varname>machinename</varname>.
> +  If you can keep the VMs states by using the <command>--keep-vm-state</command> flag.
> +<screen>
> +<prompt>$ </prompt>./result/bin/nixos-run-vms/ --keep-vm-state

```suggestion
<prompt>$ </prompt>./result/bin/nixos-run-vms --keep-vm-state
```
