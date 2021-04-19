From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudnn_cudatoolkit_11_0: 8.1.0 -> 8.1.1
Date: Mon, 19 Apr 2021 01:45:02 +0000
Message-ID: <119778.c822113119@nixpkgs.nixlore.dev>
In-Reply-To: <119778@nixpkgs.nixlore.dev>
References: <119778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119778#issuecomment-822113119
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are sure the lib directory should be 2.8 GB?

```
tree -l results/cudnn_cudatoolkit_11/lib
dr-xr-xr-x root root 6.6 GB Thu Jan  1 01:00:01 1970  lib
├── .r-xr-xr-x root root 181 KB Thu Jan  1 01:00:01 1970  libcudnn.so
├── .r-xr-xr-x root root 181 KB Thu Jan  1 01:00:01 1970  libcudnn.so.8
├── .r-xr-xr-x root root 181 KB Thu Jan  1 01:00:01 1970  libcudnn.so.8.1.1
├── .r-xr-xr-x root root 122 MB Thu Jan  1 01:00:01 1970  libcudnn_adv_infer.so
├── .r-xr-xr-x root root 122 MB Thu Jan  1 01:00:01 1970  libcudnn_adv_infer.so.8
├── .r-xr-xr-x root root 122 MB Thu Jan  1 01:00:01 1970  libcudnn_adv_infer.so.8.1.1
├── .r-xr-xr-x root root  79 MB Thu Jan  1 01:00:01 1970  libcudnn_adv_train.so
├── .r-xr-xr-x root root  79 MB Thu Jan  1 01:00:01 1970  libcudnn_adv_train.so.8
├── .r-xr-xr-x root root  79 MB Thu Jan  1 01:00:01 1970  libcudnn_adv_train.so.8.1.1
├── .r-xr-xr-x root root 699 MB Thu Jan  1 01:00:01 1970  libcudnn_cnn_infer.so
├── .r-xr-xr-x root root 699 MB Thu Jan  1 01:00:01 1970  libcudnn_cnn_infer.so.8
├── .r-xr-xr-x root root 699 MB Thu Jan  1 01:00:01 1970  libcudnn_cnn_infer.so.8.1.1
├── .r-xr-xr-x root root  95 MB Thu Jan  1 01:00:01 1970  libcudnn_cnn_train.so
├── .r-xr-xr-x root root  95 MB Thu Jan  1 01:00:01 1970  libcudnn_cnn_train.so.8
├── .r-xr-xr-x root root  95 MB Thu Jan  1 01:00:01 1970  libcudnn_cnn_train.so.8.1.1
├── .r-xr-xr-x root root 271 MB Thu Jan  1 01:00:01 1970  libcudnn_ops_infer.so
├── .r-xr-xr-x root root 271 MB Thu Jan  1 01:00:01 1970  libcudnn_ops_infer.so.8
├── .r-xr-xr-x root root 271 MB Thu Jan  1 01:00:01 1970  libcudnn_ops_infer.so.8.1.1
├── .r-xr-xr-x root root  44 MB Thu Jan  1 01:00:01 1970  libcudnn_ops_train.so
├── .r-xr-xr-x root root  44 MB Thu Jan  1 01:00:01 1970  libcudnn_ops_train.so.8
├── .r-xr-xr-x root root  44 MB Thu Jan  1 01:00:01 1970  libcudnn_ops_train.so.8.1.1
├── .r--r--r-- root root 1.4 GB Thu Jan  1 01:00:01 1970  libcudnn_static.a
└── .r--r--r-- root root 1.4 GB Thu Jan  1 01:00:01 1970  libcudnn_static_v8.a
```
