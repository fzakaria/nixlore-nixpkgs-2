From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rabbitmq-c: 0.10.0 -> 0.11.0
Date: Mon, 05 Apr 2021 06:15:49 +0000
Message-ID: <118549.c813212736@nixpkgs.nixlore.dev>
In-Reply-To: <118549@nixpkgs.nixlore.dev>
References: <118549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118549#issuecomment-813212736
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118549` at 5ebae46e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- bareos
- maxscale
- syslogng_incubator

  4 packages skipped due to time constraints:

- ceph (ceph-dev)
- ceph-client
- libceph
- qemu_full

  5 packages built successfully:

- collectd
- collectd-data
- rabbitmq-c
- rsyslog
- syslogng

--------

Result of `nixpkgs-review pr 118549` at 5ebae46e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- bareos
- maxscale
- samba4Full
- sambaFull
- syslogng_incubator

  4 packages skipped due to time constraints:

- ceph (ceph-dev)
- ceph-client
- libceph
- qemu_full

  5 packages built successfully:

- collectd
- collectd-data
- rabbitmq-c
- rsyslog
- syslogng

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/rabbitmq-c/default.nix:17:3:
```
   |
17 |   meta = with lib; {
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

xmlto is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/rabbitmq-c/default.nix:15:3:
```
   |
15 |   buildInputs = [ openssl popt xmlto ];
   |   ^
```
