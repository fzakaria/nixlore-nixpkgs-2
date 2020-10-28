From: "luc65r" <luc65r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Bump gcc to gcc10 and binutils to 2.34
Date: Wed, 28 Oct 2020 16:47:26 +0000
Message-ID: <89793.c718065058@nixpkgs.nixlore.dev>
In-Reply-To: <89793@nixpkgs.nixlore.dev>
References: <89793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89793#issuecomment-718065058
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [Hydra jobset](https://hydra.nixos.org/jobset/nixos/binutils-2.34) fails evaluating with this error:
```
hydra-eval-jobs returned exit code 1:
error: "error: --- ThrownError --- hydra-eval-jobs
The option `virtualisation.qemu' does not exist. Definition values:
- In `/nix/store/ls43vcjhan3yfg1g5cpr6xqa5cqqx6sj-source/nixos/modules/testing/test-instrumentation.nix':
    {
      consoles = [ ];
      package = {
        _type = \"override\";
        content = <derivation /nix/store/ggw9cqx85hy1nmzbr1nsmbylsfvj7b3j-qemu-host-cpu-only-for-vm-tests-5.1.0.drv>;
    ..."
error: [json.exception.type_error.302] type must be string, but is null
```
What can I do?
