From: "uhthomas" <uhthomas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kubernetes etcd does not start correctly
Date: Mon, 24 May 2021 13:32:05 +0000
Message-ID: <124037.c847044989@nixpkgs.nixlore.dev>
In-Reply-To: <124037@nixpkgs.nixlore.dev>
References: <124037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124037#issuecomment-847044989
X-GitHub-Login: uhthomas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cmacrae 

```
[ERROR] May 24 13:23:52 5dc508ed7c systemd[1]: Starting etcd key-value store...
[ERROR] May 24 13:25:22 5dc508ed7c systemd[1]: etcd.service: start-pre operation timed out. Terminating.
[ERROR] May 24 13:25:22 5dc508ed7c systemd[1]: etcd.service: Control process exited, code=killed, status=15/TERM
[ERROR] May 24 13:25:22 5dc508ed7c systemd[1]: etcd.service: Failed with result 'timeout'.
[ERROR] May 24 13:25:22 5dc508ed7c systemd[1]: Failed to start etcd key-value store.
```

No luck.
