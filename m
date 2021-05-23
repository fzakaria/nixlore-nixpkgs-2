From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lynis: 3.0.3 -> 3.0.4
Date: Sun, 23 May 2021 10:03:25 +0000
Message-ID: <124096.r666250286@nixpkgs.nixlore.dev>
In-Reply-To: <124096@nixpkgs.nixlore.dev>
References: <124096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124096#pullrequestreview-666250286
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/124096#issuecomment-846536566)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-124096]$ ./results/lynis/bin/lynis audit system

[ Lynis 3.0.4 ]

################################################################################
  Lynis comes with ABSOLUTELY NO WARRANTY. This is free software, and you are
  welcome to redistribute it under the terms of the GNU General Public License.
  See the LICENSE file for details about using this software.

  2007-2021, CISOfy - https://cisofy.com/lynis/
  Enterprise support available (compliance, plugins, interface and tools)
################################################################################


[+] Initializing program
------------------------------------

  ###################################################################
  #                                                                 #
  #   NON-PRIVILEGED SCAN MODE                                      #
  #                                                                 #
  ###################################################################

  NOTES:
  --------------
  * Some tests will be skipped (as they require root permissions)
  * Some tests might fail silently or give different results

^C
Interrupt detected.
\033[0CCleaning up...\033[0C [ DONE ]
[...]           
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
