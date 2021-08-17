From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nzbget: add settings option
Date: Tue, 17 Aug 2021 11:02:17 +0000
Message-ID: <132722.c900199198@nixpkgs.nixlore.dev>
In-Reply-To: <132722@nixpkgs.nixlore.dev>
References: <132722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132722#issuecomment-900199198
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the following configuration
```nix
services.nzbget.settings = {
  ControlIP = "127.0.0.1";
  MainDir = "...";
  DestDir = "\${MainDir}/complete";
  DiskSpace = 0;
  "Server1.Name" = "...";
  "Server1.Host" = "...";
  "Server1.Port" = 119;
  "Server1.Username" = "...";
  "Server1.Password" = "...";
  "Server1.Connections" = 2;
};
```
and the default config file all but `ControlIP` are ignored.
