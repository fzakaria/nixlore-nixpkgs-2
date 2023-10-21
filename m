From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python-matter-server` missing runtime dependencies in nixpkgs-unstable.
Date: Sat, 21 Oct 2023 12:17:47 +0000
Message-ID: <255774.c1773773009@nixpkgs.nixlore.dev>
In-Reply-To: <255774@nixpkgs.nixlore.dev>
References: <255774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255774#issuecomment-1773773009
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also building things from the `connectedhomeip` is problematic, since the full source checkout is a whopping 27 GB, while our current output limit is 3 GB.

And then it goes on to download even more things to "bootstrap".

```
❯ ./scripts/build_python.sh
Input values: chip_detail_logging = false , chip_mdns = "", enable_pybindings = false, chip_case_retry_delta="", pregen_dir=""

  WELCOME TO...

         █
         █
     ▄   █   ▄                                █     █
     ▀▀█████▀▀      ▄▀▀▀▄ ▄▀▀▀▄    ▄▀▀▀▀▄█  ▀▀█▀▀▀▀▀█▀▀   ▄▀▀▀▀▄    ▄▀▀
   ▀█▄       ▄█▀   █     █     █  █      █    █     █    █▄▄▄▄▄▄█  █   
     ▀█▄   ▄█▀     █     █     █  █      █    █     █    █         █   
  ▄██▀▀█   █▀▀██▄  █     █     █   ▀▄▄▄▄▀█    ▀▄▄   ▀▄▄   ▀▄▄▄▄▀   █   
 ▀▀    █   █    ▀▀

  BOOTSTRAP! Bootstrap may take a few minutes; please be patient.

Downloading and installing packages into local source directory:

  Setting up CIPD package manager...[-]
```
