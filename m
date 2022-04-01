From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ff2mpv: init at 4.0.0
Date: Fri, 01 Apr 2022 00:36:08 +0000
Message-ID: <166581.c1085268260@nixpkgs.nixlore.dev>
In-Reply-To: <166581@nixpkgs.nixlore.dev>
References: <166581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166581#issuecomment-1085268260
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can also do this directly with the Firefox wrapper in Nixpkgs:

```nix
programs.firefox.override {
  extraNativeMessagingHosts = [ pkgs.ff2mpv ];
}
```
