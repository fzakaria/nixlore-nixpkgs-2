From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ff2mpv: init at 4.0.0
Date: Fri, 01 Apr 2022 00:12:05 +0000
Message-ID: <166581.c1085255213@nixpkgs.nixlore.dev>
In-Reply-To: <166581@nixpkgs.nixlore.dev>
References: <166581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166581#issuecomment-1085255213
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`$out/lib/mozilla/native-messaging-hosts/ff2mpv.json` needs to be placed in `~/.mozilla/native-messaging-hosts/` which I do in my `home.nix` with:

```nix
{
  home.file.".mozilla/native-messaging-hosts/ff2mpv.json".source = "${pkgs.ff2mpv}/lib/mozilla/native-messaging-hosts/ff2mpv.json";
}
```
