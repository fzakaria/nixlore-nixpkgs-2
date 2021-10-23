From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] gnuradio: various updates
Date: Sat, 23 Oct 2021 14:21:44 +0000
Message-ID: <142557.c950160041@nixpkgs.nixlore.dev>
In-Reply-To: <142557@nixpkgs.nixlore.dev>
References: <142557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142557#issuecomment-950160041
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get a lot of failures on nixos x86_64 along the lines of:

```
builder for '/nix/store/0jgv4a8klxaaq34n8wakfi11vyywvk2a-gr-limesdr-3.0.1.drv' failed with exit code 1; last 10 log lines:
    be NOT FOUND.  Reason given by package:
  
    The following imported targets are referenced, but are missing:
    gnuradio::gnuradio-runtime
  
  
  
  -- Configuring incomplete, errors occurred!
  See also "/build/source/build/CMakeFiles/CMakeOutput.log".
  See also "/build/source/build/CMakeFiles/CMakeError.log".
```
