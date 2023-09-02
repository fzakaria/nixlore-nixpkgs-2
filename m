From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmctl: init at 1.93.1
Date: Sat, 02 Sep 2023 14:34:39 +0000
Message-ID: <251953.c1703850211@nixpkgs.nixlore.dev>
In-Reply-To: <251953@nixpkgs.nixlore.dev>
References: <251953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251953#issuecomment-1703850211
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`vmctl` is already packaged as part of `victoriametrics`. Is there a reason to have it in a separated package?

```
📂 /nix/store/ycw8pvyw37bbppaizkdry4qbkkyi54ry-VictoriaMetrics-1.93.1
└── 📂 bin
    ├── generator
    ├── victoria-logs
    ├── victoria-metrics
    ├── vmagent
    ├── vmalert
    ├── vmauth
    ├── vmbackup
    ├── vmctl
    └── vmrestore
```
