From: "viperML" <viperML@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwg-panel: 0.5.7 -> 0.6.1
Date: Sun, 06 Mar 2022 14:20:05 +0000
Message-ID: <159600.c1059971317@nixpkgs.nixlore.dev>
In-Reply-To: <159600@nixpkgs.nixlore.dev>
References: <159600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159600#issuecomment-1059971317
X-GitHub-Login: viperML
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dasbus was finally added. I tried adding it to the `propagatedBuildInputs`, but still got this error after building and running:

```
Couldn't load system tray, is 'python-dbus' installed?
```

cc @berbiche
