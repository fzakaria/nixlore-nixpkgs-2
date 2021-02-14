From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: yabridge/yabridgectl
Date: Sun, 14 Feb 2021 18:18:07 +0000
Message-ID: <108791.c778817860@nixpkgs.nixlore.dev>
In-Reply-To: <108791@nixpkgs.nixlore.dev>
References: <108791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108791#issuecomment-778817860
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@robbert-vdh Hmm, apparently the path to the VST host is too long :stuck_out_tongue:
```
[Upright Piano-6EIMQWuy] Initializing yabridge version 3.0.0
[Upright Piano-6EIMQWuy] host:          '/home/kira/.nix-profile/bin/yabridge-host.exe'
[Upright Piano-6EIMQWuy] plugin:        '/home/kira/Downloads/Upright_Piano_Windows_VST3_64-bit/Upright Piano Windows VST3 64-bit/Upright Piano.vst3'
[Upright Piano-6EIMQWuy] plugin type:   'VST3'
[Upright Piano-6EIMQWuy] realtime:      'no'
[Upright Piano-6EIMQWuy] sockets:       '/run/user/1000/yabridge-Upright Piano-6EIMQWuy'
[Upright Piano-6EIMQWuy] wine prefix:   '<default>'
[Upright Piano-6EIMQWuy] wine version:  '6.0 (Staging)'
[Upright Piano-6EIMQWuy] 
[Upright Piano-6EIMQWuy] config from:   '<defaults>'
[Upright Piano-6EIMQWuy] hosting mode:  'individually, 64-bit'
[Upright Piano-6EIMQWuy] other options: '<none>'
[Upright Piano-6EIMQWuy] 
[Upright Piano-6EIMQWuy] Enabled features:
[Upright Piano-6EIMQWuy] - VST3 support
[Upright Piano-6EIMQWuy] 
[Upright Piano-6EIMQWuy] [Wine STDERR] 002c:fixme:winediag:LdrInitializeThunk wine-staging 6.0 is a testing version containing experimental patches.
[Upright Piano-6EIMQWuy] [Wine STDERR] 002c:fixme:winediag:LdrInitializeThunk Please mention your exact version when filing bug reports on winehq.org.
[Upright Piano-6EIMQWuy] [Wine STDERR] 0050:err:ole:start_rpcss Failed to start RpcSs service
[Upright Piano-6EIMQWuy] [Wine STDOUT] Initializing yabridge host version 2.2.1
[Upright Piano-6EIMQWuy] [Wine STDERR] Error while initializing Wine VST host:
[Upright Piano-6EIMQWuy] [Wine STDERR] File name too long
[Upright Piano-6EIMQWuy] The Wine host process has exited unexpectedly. Check the output above for more information.
```
