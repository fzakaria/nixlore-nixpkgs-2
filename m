From: "mdecimus" <mdecimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-mail: init at 0.3.1
Date: Fri, 28 Jul 2023 07:39:12 +0000
Message-ID: <234672.c1655200597@nixpkgs.nixlore.dev>
In-Reply-To: <234672@nixpkgs.nixlore.dev>
References: <234672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234672#issuecomment-1655200597
X-GitHub-Login: mdecimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick update: Version `0.3.2` now allows reading OAuth keys from files as well. By default the configuration script generates a random OAuth key which is embedded in the configuration file (`oauth.key` attribute). In Nix you could either extract the auto-generated key to a file or simply ignore it and replace with it the path to a key you generated, for instance:

```toml
[oauth]
key = "file:///path/to/key"
```
