From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim with ctrlp plugin unable to read/write temporary files
Date: Sat, 05 Nov 2022 02:33:30 +0000
Message-ID: <174420.c1304381815@nixpkgs.nixlore.dev>
In-Reply-To: <174420@nixpkgs.nixlore.dev>
References: <174420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174420#issuecomment-1304381815
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fzf plugin gives more output. Dropping it here so I can hopefully keep track of it.
```
Error detected while processing function fzf#vim#files[15]..<SNR>78_fzf[1]..<SNR>78_check_requirements[11]..fzf#exec[20]..<SNR>27_compare_binary_versions[1]..<SNR>27_get_
version:
line    5:
E282: Cannot read from "/tmp/v5mhjbZ/1"
E282: Cannot read from "/tmp/v5mhjbZ/2"
E282: Cannot read from "/tmp/v5mhjbZ/3"
E282: Cannot read from "/tmp/v5mhjbZ/4"
E282: Cannot read from "/tmp/v5mhjbZ/5"
Error detected while processing function fzf#vim#files[15]..<SNR>78_fzf[1]..<SNR>78_check_requirements[11]..fzf#exec[31]..function fzf#vim#files[15]..<SNR>78_fzf[1]..<SNR
>78_check_requirements[11]..fzf#exec:
line   31:
E605: Exception not caught: Failed to run "/nix/store/00381gawxsx4l6k324i547g3fgwichc5-vimplugin-fzf-0.34.0/bin/fzf --version"
```
