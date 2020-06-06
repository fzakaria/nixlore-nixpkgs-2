From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ssmtp: add settings option
Date: Sat, 06 Jun 2020 15:07:03 +0000
Message-ID: <89662.c640075263@nixpkgs.nixlore.dev>
In-Reply-To: <89662@nixpkgs.nixlore.dev>
References: <89662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89662#issuecomment-640075263
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ping @sjau for testing and approval. Usage as follows:
```
services.ssmtp.enable = true;
services.ssmtp.hostName = "mail.example.org";
...
services.ssmtp.settings = {
  Debug = true;
  # NOTE: you can set any value ssmtp.conf accepts here
};
```
