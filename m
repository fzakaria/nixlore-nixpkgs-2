From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] log4shell-detector: unstable-2021-12-15 -> unstable-2021-12-16
Date: Fri, 17 Dec 2021 08:02:04 +0000
Message-ID: <150992.c996513730@nixpkgs.nixlore.dev>
In-Reply-To: <150992@nixpkgs.nixlore.dev>
References: <150992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150992#issuecomment-996513730
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
ew/pr-150992-1]$ ./results/log4shell-detector/bin/.log4shell-detector-wrapped 
[E] No support for zstandard files without 'zstandard' library
     __             ____ ______       ____  ___      __          __          
    / /  ___  ___ _/ / // __/ /  ___ / / / / _ \___ / /____ ____/ /____  ____
   / /__/ _ \/ _ `/_  _/\ \/ _ \/ -_) / / / // / -_) __/ -_) __/ __/ _ \/ __/
  /____/\___/\_, / /_//___/_//_/\__/_/_/ /____/\__/\__/\__/\__/\__/\___/_/ 
            /___/                                                            
 
  Version 0.11.0, Florian Roth

[.] Starting scan DATE: 2021-12-17 09:01:46.374888
[W] Warning: You haven't selected a path (-p path) or automatic evaluation of log paths (--auto). Log4Shell-Detector will activate the automatic path evaluation (--auto) for your convenience.
[.] Automatically evaluating the folders to which apps write logs ...
[.] No exploitation attempts detected in the scan
[.] Finished scan DATE: 2021-12-17 09:01:46.387729
[.] Scan took the following time to complete DURATION: 0 hours 0 minutes 0 seconds
```
