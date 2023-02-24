From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudnn: init 8.8.0; rewrite to assist maintainability
Date: Fri, 24 Feb 2023 22:38:26 +0000
Message-ID: <217363.c1444606355@nixpkgs.nixlore.dev>
In-Reply-To: <217363@nixpkgs.nixlore.dev>
References: <217363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217363#issuecomment-1444606355
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing the following error:
```
error: builder for '/nix/store/0sczii183mc2wkx9xlx5a7839cdymapj-cudnn-linux-x86_64-8.8.0.121_cuda11-archive.tar.xz.drv' failed with exit code 1;
       last 10 log lines:
       > Warning: Problem : timeout. Will retry in 1 seconds. 3 retries left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (6) Could not resolve host: https
       > Warning: Problem : timeout. Will retry in 2 seconds. 2 retries left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (6) Could not resolve host: https
       > Warning: Problem : timeout. Will retry in 4 seconds. 1 retries left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (6) Could not resolve host: https
       >
       > trying =//developer.download.nvidia.com/compute/cudnn/redist/cudnn/linux-x86_64/cudnn-linux-x86_64-8.8.0.121_cuda11-archive.tar.xz
       > curl: (3) URL using bad/illegal format or missing URL
       > error: cannot download cudnn-linux-x86_64-8.8.0.121_cuda11-archive.tar.xz from any mirror
       For full logs, run 'nix log /nix/store/0sczii183mc2wkx9xlx5a7839cdymapj-cudnn-linux-x86_64-8.8.0.121_cuda11-archive.tar.xz.drv'.
```
