From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Sun, 04 Jul 2021 22:36:28 +0000
Message-ID: <119110.c873675630@nixpkgs.nixlore.dev>
In-Reply-To: <119110@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#issuecomment-873675630
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me videos don't want to play and the logs sometimes contain:
```
Jul 05 00:35:32 nixos npm[240713]: [peertube.localhost:80] 2021-07-05 00:35:32.102 error: Error in controller. {
Jul 05 00:35:32 nixos npm[240713]:   "err": "RangeNotSatisfiableError: Range Not Satisfiable\n    at SendStream.error (/nix/store/lvm95kwj2v8m7jwbr19dv15bsaphq41j-peertube-server-yarn-modules-3.2.1/node_modules/send/index.js:270:31)\n    at SendStream.send (/nix/store/lvm95kwj2v8m7jwbr19dv15bsaphq41j-peertube-server-yarn-modules-3.2.1/node_modules/send/index.js:670:19)\n    at onstat (/nix/store/lvm95kwj2v8m7jwbr19dv15bsaphq41j-peertube-server-yarn-modules-3.2.1/node_modules/send/index.js:729:10)\n    at FSReqCallback.oncomplete (fs.js:193:5)"
Jul 05 00:35:32 nixos npm[240713]: }
```
I don't know why though - maybe I will try again tomorrow. I should probably try without the sandboxing to ensure this doesn't break it in suble ways. Maybe also the node version is at fault. Couldn't find anything else at first glance.
