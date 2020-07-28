From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.nest-asyncio: 1.3.3 -> 1.4.0
Date: Tue, 28 Jul 2020 21:41:56 +0000
Message-ID: <93920.r457049476@nixpkgs.nixlore.dev>
In-Reply-To: <93920@nixpkgs.nixlore.dev>
References: <93920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93920#pullrequestreview-457049476
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/93920
2 packages marked as broken and skipped:
python37Packages.qasm2image python38Packages.qasm2image

6 packages failed to build:
python37Packages.nbclient python37Packages.papermill python37Packages.qiskit python38Packages.nbclient python38Packages.papermill python38Packages.qiskit

4 packages built:
python37Packages.nest-asyncio python37Packages.qiskit-ibmq-provider python38Packages.nest-asyncio python38Packages.qiskit-ibmq-provider
```

cc @drewrisinger

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
