From: "pmarreck" <pmarreck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Packaging request] Bluemail
Date: Thu, 01 Dec 2022 22:47:46 +0000
Message-ID: <154270.c1334543199@nixpkgs.nixlore.dev>
In-Reply-To: <154270@nixpkgs.nixlore.dev>
References: <154270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154270#issuecomment-1334543199
X-GitHub-Login: pmarreck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not working over here, should I file a bug?
```
❯ bluemail &
[2] 14610
[1]   Trace/breakpoint trap   (core dumped) bluemail
❯ 12/1/2022, 5:43:25 PM :: Main thread initialized
12/1/2022, 5:43:25 PM :: Getting system flags
12/1/2022, 5:43:25 PM :: isLinux true
12/1/2022, 5:43:25 PM :: isMac false
12/1/2022, 5:43:25 PM :: isWindows false
12/1/2022, 5:43:25 PM :: isWindowsExeBuild false
12/1/2022, 5:43:25 PM :: isWindowsStoreBuild false
12/1/2022, 5:43:25 PM :: Retrieving process agrs
12/1/2022, 5:43:25 PM :: #0: || /nix/store/6vg36rzfcbgdn5wl61n43hvj2v1lm757-bluemail-1.131.4-1795/bluemail || type: string -- /nix/store/6vg36rzfcbgdn5wl61n43hvj2v1lm757-bluemail-1.131.4-1795/bluemail
12/1/2022, 5:43:25 PM :: Retrieving LoginItemSettings
12/1/2022, 5:43:25 PM :: {"openAtLogin":false,"openAsHidden":false,"restoreState":false,"wasOpenedAtLogin":false,"wasOpenedAsHidden":false}
12/1/2022, 5:43:26 PM :: APP child-process-gone, uptimeSeconds: 0, exitCode: 159, reason: crashed, type: GPU, serviceName: GPU, name: na
12/1/2022, 5:43:26 PM :: APP child-process-gone, uptimeSeconds: 0, exitCode: 159, reason: crashed, type: GPU, serviceName: GPU, name: na
12/1/2022, 5:43:26 PM :: APP child-process-gone, uptimeSeconds: 1, exitCode: 159, reason: crashed, type: GPU, serviceName: GPU, name: na
12/1/2022, 5:43:27 PM :: APP child-process-gone, uptimeSeconds: 1, exitCode: 159, reason: crashed, type: GPU, serviceName: GPU, name: na
12/1/2022, 5:43:27 PM :: APP child-process-gone, uptimeSeconds: 1, exitCode: 159, reason: crashed, type: GPU, serviceName: GPU, name: na
[14610:1201/174327.869170:FATAL:gpu_data_manager_impl_private.cc(415)] GPU process isn't usable. Goodbye.
```
I'm on an Nvidia GPU (this is output from my own tool):
```
❯ nvidia
Driver: 520.56.06
Devices:
[GeForce RTX 2080 Ti Rev. A] (rev a1)
[GeForce RTX 3080 Ti] (rev a1)
```
