From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exploitdb: 2021-08-06 -> 2021-08-11
Date: Wed, 11 Aug 2021 18:04:26 +0000
Message-ID: <133527.r727788772@nixpkgs.nixlore.dev>
In-Reply-To: <133527@nixpkgs.nixlore.dev>
References: <133527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133527#pullrequestreview-727788772
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/133527#issuecomment-897032908)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-133527]$ ./results/exploitdb/bin/searchsploit Netgear
[i] Found (#1): /home/fab/.cache/nixpkgs-review/pr-133527/results/exploitdb/bin/files_exploits.csv
[i] To remove this message, please edit "/home/fab/.cache/nixpkgs-review/pr-133527/results/exploitdb/bin/.searchsploit_rc" for "files_exploits.csv" (package_array: exploitdb)

[i] Found (#1): /home/fab/.cache/nixpkgs-review/pr-133527/results/exploitdb/bin/files_shellcodes.csv
[i] To remove this message, please edit "/home/fab/.cache/nixpkgs-review/pr-133527/results/exploitdb/bin/.searchsploit_rc" for "files_shellcodes.csv" (package_array: exploitdb)

------------------------------------------------------------------------------------------------- ---------------------------------
 Exploit Title                                                                                   |  Path
------------------------------------------------------------------------------------------------- ---------------------------------
Netgear - 'TelnetEnable' Magic Packet (Metasploit)                                               | hardware/remote/44245.rb
Netgear D6300B - '/diag.cgi?IPAddr4' Remote Command Execution                                    | hardware/remote/39089.txt
[...]
Shellcodes: No Results
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
