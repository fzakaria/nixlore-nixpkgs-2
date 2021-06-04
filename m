From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubevirt: init at 0.41.0
Date: Fri, 04 Jun 2021 07:17:59 +0000
Message-ID: <125561.r675987742@nixpkgs.nixlore.dev>
In-Reply-To: <125561@nixpkgs.nixlore.dev>
References: <125561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125561#pullrequestreview-675987742
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be nice have the version in the output. Could you please check if it possible to adjust `ldflags` (usually the Makefile contains hints)? 
 
```bash
...ew/pr-125561]$ ./results/kubevirt/bin/virtctl version
Client Version: version.Info{GitVersion:"v0.0.0-master+$Format:%h$", GitCommit:"$Format:%H$", GitTreeState:"", BuildDate:"1970-01-01T00:00:00Z", GoVersion:"go1.16.4", Compiler:"gc", Platform:"linux/amd64"}
dial tcp [::1]:8080: connect: connection refused
```
