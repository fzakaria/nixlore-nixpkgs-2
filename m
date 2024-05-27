From: "Jacoby6000" <Jacoby6000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos 22.05 GUI installer's manual partition creation is ... broken
Date: Mon, 27 May 2024 16:59:24 +0000
Message-ID: <175608.c2133834874@nixpkgs.nixlore.dev>
In-Reply-To: <175608@nixpkgs.nixlore.dev>
References: <175608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175608#issuecomment-2133834874
X-GitHub-Login: Jacoby6000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that this is still an issue. Struggling to get nixos running with the partitioning scheme I want because of it.  
```
PRETTY_NAME="NixOS 23.11 (Tapir)"
BUILD_ID="23.11.7313.9d29cd266ceb"
```

I was able to work around the issue by manually partitioning on the CLI, restarting the installer, then editing each of the partitions within the installer to add mountpoints and flags.
