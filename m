From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: 19.03.4 -> 20.10.2
Date: Mon, 01 Feb 2021 16:51:47 +0000
Message-ID: <108960.c770998066@nixpkgs.nixlore.dev>
In-Reply-To: <108960@nixpkgs.nixlore.dev>
References: <108960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108960#issuecomment-770998066
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This broke the kubelet service from kubernetes:
> 
> ```
> Jan 31 21:21:32 eve kubelet[30515]: F0131 21:21:32.419449   30515 server.go:265] failed to run Kubelet: misconfiguration: kubelet cgroup driver: "cgroupfs" is different from docker cgroup driver: "systemd"
> ```

Addressed in https://github.com/NixOS/nixpkgs/pull/111590
