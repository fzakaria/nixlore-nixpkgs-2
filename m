From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: binance
Date: Fri, 22 Oct 2021 22:11:47 +0000
Message-ID: <142603.c949987506@nixpkgs.nixlore.dev>
In-Reply-To: <142603@nixpkgs.nixlore.dev>
References: <142603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142603#issuecomment-949987506
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, I am trying to package this one, but I'm still stuck at finding what might cause this:

```
·> ./result/bin/binance
┌─────────────────────┬───────────────────────────────────────────────────┐
│       (index)       │                      Values                       │
├─────────────────────┼───────────────────────────────────────────────────┤
│      UserData       │           '/home/bjorn/.config/Binance'           │
│     Store.json      │   '/home/bjorn/.config/Binance/app-store.json'    │
│ simple-storage.json │ '/home/bjorn/.config/Binance/simple-storage.json' │
│   Micro app store   │   '/home/bjorn/.config/Binance/MicroAppStorage'   │
│         Log         │        '/home/bjorn/.config/Binance/logs'         │
└─────────────────────┴───────────────────────────────────────────────────┘
(node:898737) MaxListenersExceededWarning: Possible EventEmitter memory leak detected. 11 web-contents-created listeners added to [App]. Use emitter.setMaxListeners() to increase limit
(Use `electron --trace-warnings ...` to show where the warning was created)
[898784:1022/172645.588251:ERROR:sandbox_linux.cc(374)] InitializeSandbox() called with multiple threads in process gpu-process.
(node:898737) MaxListenersExceededWarning: Possible EventEmitter memory leak detected. 11 did-stop-loading listeners added to [EventEmitter]. Use emitter.setMaxListeners() to increase limit
```

A window is showing on the dock, but there is nothing.
![Screenshot from 2021-10-22 17-28-03](https://user-images.githubusercontent.com/8378365/138533225-83e5a162-7881-4304-b1c5-0d159c7e757b.png)

EDIT: Found it is an Electron application. Still not working, but at least it's not a core dumped error.
