From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] nixos-vm/tests: Refactor nixos-vm tests
Date: Thu, 03 Jun 2021 21:31:06 +0000
Message-ID: <125418.rc645138281@nixpkgs.nixlore.dev>
In-Reply-To: <125418.rc644510832@nixpkgs.nixlore.dev>
References: <125418@nixpkgs.nixlore.dev> <125418.rc644510832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125418#discussion_r645138281
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/lib/driver.py b/nixos/lib/test-driver/lib/driver.py
> @@ -0,0 +1,256 @@
> [...]
> +def test_script() -> None:
> +    exec(os.environ["testScript"])
> +
> +
> +class Driver():
> +    def __init__(self, machine_class, log, vm_scripts, keep_vm_state,
> +                 configure_python_repl=id,
> +                 machine_config_modifier=lambda x: x):

I took this out in current version, since I suspect it won't be needed anymore. We'll see, though.
