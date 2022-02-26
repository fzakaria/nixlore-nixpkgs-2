From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frostwire-bin: 6.9.5 -> 6.9.7
Date: Sat, 26 Feb 2022 11:44:45 +0000
Message-ID: <161951.r894400951@nixpkgs.nixlore.dev>
In-Reply-To: <161951@nixpkgs.nixlore.dev>
References: <161951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161951#pullrequestreview-894400951
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

<del>

[Still](https://github.com/NixOS/nixpkgs/pull/152880#pullrequestreview-842326204) does not launch.
```
HOSTNAME IS inspiron
Starting FrostWire...
Loading FrostWire:
/nix/store/5vlalimxpvykfnqhpwyzd7a6169jc1yy-frostwire-6.9.7/share/java/frostwire: line 82: /nix/store/5vlalimxpvykfnqhpwyzd7a6169jc1yy-frostwire-6.9.7/share/java/jre/bin/java: No such file or directory

/nix/store/5vlalimxpvykfnqhpwyzd7a6169jc1yy-frostwire-6.9.7/share/java/jre/bin
******************************************************************
Something went wrong with FrostWire.
Maybe you're using the wrong version of Java?
(FrostWire is tested against and works best with with OpenJDK 11+)
The version of Java in your PATH is:
openjdk version "17.0.1" 2021-10-19
OpenJDK Runtime Environment (build 17.0.1+12-nixos)
OpenJDK 64-Bit Server VM (build 17.0.1+12-nixos, mixed mode, sharing)
```
</del>

---

**Edit**: Launches after 4efc3afabb3e89a14407fa74d27d6284b435577f
