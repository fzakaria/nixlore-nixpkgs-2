From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] test-driver.py: delete VM state directory after test run
Date: Fri, 19 Jun 2020 06:11:54 +0000
Message-ID: <91046.rc442649867@nixpkgs.nixlore.dev>
In-Reply-To: <91046.patch.7e7aa529d949@nixpkgs.nixlore.dev>
References: <91046@nixpkgs.nixlore.dev> <91046.patch.7e7aa529d949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91046#discussion_r442649867
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/running-nixos-tests-interactively.xml b/nixos/doc/manual/development/running-nixos-tests-interactively.xml
> @@ -33,12 +29,14 @@ starting VDE switch for network 1
> [...]
> -  defined by test.
> +  The script <command>nixos-run-vms</command> starts the virtual machines defined by test.
>   </para>
> 
>   <para>
> -  The machine state is kept across VM restarts in
> -  <filename>/tmp/vm-state-</filename><varname>machinename</varname>.
> +  If you can keep the VMs states by using the <command>--keep-vm-state</command> flag.

"You can keep the..." minus the "If"
