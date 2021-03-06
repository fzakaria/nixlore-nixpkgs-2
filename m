From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.py-cpuinfo: add sysctl to runtime dependencies
Date: Sat, 06 Mar 2021 06:30:45 +0000
Message-ID: <115220.r605733804@nixpkgs.nixlore.dev>
In-Reply-To: <115220@nixpkgs.nixlore.dev>
References: <115220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115220#pullrequestreview-605733804
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```ShellSession
[nix-shell:~/.../nixpkgs-review/pr-115220-1]$ python
Python 3.8.8 (default, Feb 21 2021, 06:37:46) 
[Clang 7.1.0 (tags/RELEASE_710/final)] on darwin
Type "help", "copyright", "credits" or "license" for more information.
>>> from cpuinfo import get_cpu_info
>>> 
>>> for key, value in get_cpu_info().items():
...         print("{0}: {1}".format(key, value))
... 
python_version: 3.8.8.final.0 (64 bit)
cpuinfo_version: [7, 0, 0]
cpuinfo_version_string: 7.0.0
arch: X86_64
bits: 64
count: 4
arch_string_raw: x86_64
vendor_id_raw: GenuineIntel
brand_raw: Intel(R) Core(TM) i5-4288U CPU @ 2.60GHz
hz_advertised_friendly: 2.6000 GHz
hz_actual_friendly: 2.6000 GHz
hz_advertised: [2600000000, 0]
hz_actual: [2600000000, 0]
l2_cache_size: 262144
stepping: 1
model: 69
family: 6
flags: ['1gbpage', 'abm', 'acpi', 'aes', 'apic', 'avx', 'avx1.0', 'avx2', 'bmi1', 'bmi2', 'clflush', 'clfsh', 'cmov', 'cx16', 'cx8', 'de', 'ds', 'ds_cpl', 'dscpl', 'dtes64', 'dts', 'em64t', 'erms', 'est', 'f16c', 'fma', 'fpu', 'fpu_csds', 'fxsr', 'ht', 'htt', 'ibrs', 'invpcid', 'l1df', 'lahf', 'lahf_lm', 'lzcnt', 'mca', 'mce', 'mdclear', 'mmx', 'mon', 'monitor', 'movbe', 'msr', 'mtrr', 'osxsave', 'pae', 'pat', 'pbe', 'pcid', 'pclmulqdq', 'pdcm', 'pge', 'pni', 'popcnt', 'pse', 'pse36', 'rdrand', 'rdrnd', 'rdtscp', 'rdwrfsgs', 'seglim64', 'sep', 'smep', 'ss', 'ssbd', 'sse', 'sse2', 'sse3', 'sse4.1', 'sse4.2', 'sse4_1', 'sse4_2', 'ssse3', 'stibp', 'syscall', 'tm', 'tm2', 'tpr', 'tsc', 'tsc_thread_offset', 'tscdeadline', 'tsci', 'tsctmr', 'vme', 'vmx', 'x2apic', 'xd', 'xsave', 'xtpr']
l2_cache_line_size: 256
l2_cache_associativity: 6

Reviewed-by: siraben <siraben@users.noreply.github.com>
